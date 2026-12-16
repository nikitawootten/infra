return {
	{
		"snacks.nvim",
		auto_enable = true,
		lazy = false,
		priority = 1000,
		after = function(_)
			require("snacks").setup({
				bigfile = { enabled = true },
				quickfile = { enabled = true },
				input = { enabled = true },
				notifier = { enabled = true },
				words = { enabled = true },
				explorer = { replace_netrw = true },
				-- NB: auto_close closes the picker whenever another window is focused.
				-- The explorer has to stay open to work as a toggleable sidebar.
				picker = { sources = { explorer = { auto_close = false } } },
				git = {},
				terminal = {
					win = {
						keys = {
							zoom = {
								"<S-Esc>",
								function()
									local was_typing = vim.fn.mode() == "t"
									Snacks.zen.zoom()
									if was_typing then
										vim.cmd.startinsert()
									end
								end,
								mode = { "n", "t" },
								desc = "Toggle terminal zoom",
							},
						},
					},
				},

				scope = {},
				indent = { animate = { enabled = false } },
				statuscolumn = {
					left = { "mark", "git" },
					right = { "sign", "fold" },
					folds = { open = false, git_hl = false },
					git = { patterns = { "GitSign", "MiniDiffSign" } },
					refresh = 50,
				},
			})

			-- Sidebar/terminal toggles
			local function toggle_explorer()
				local explorer = Snacks.picker.get({ source = "explorer" })[1]
				if not explorer then
					Snacks.explorer.open()
				elseif explorer:is_focused() then
					explorer:close()
				else
					explorer:focus()
				end
			end
			-- Snacks.terminal.focus already implements exactly that three-state behaviour.
			local function toggle_terminal()
				Snacks.terminal.focus()
			end
			local function toggle_agent_terminal(command)
				Snacks.terminal({ command }, {
					win = {
						keys = {
							rewind = {
								"<C-Esc>",
								function(win)
									local job = vim.b[win.buf].terminal_job_id
									vim.api.nvim_chan_send(job, "\027")
									-- Give the app time to recognize each Escape as a separate keypress.
									vim.defer_fn(function()
										if vim.fn.jobwait({ job }, 0)[1] == -1 then
											vim.api.nvim_chan_send(job, "\027")
										end
									end, 100)
								end,
								mode = "t",
								desc = "Rewind",
							},
						},
					},
				})
			end

			vim.keymap.set("n", "-", toggle_explorer, { desc = "Toggle file explorer" })
			vim.keymap.set("n", "<M-b>", toggle_explorer, { desc = "Toggle file explorer" })
			vim.keymap.set({ "n", "t" }, "<C-`>", toggle_terminal, { desc = "Toggle terminal" })
			vim.keymap.set("n", "<C-\\>", toggle_terminal, { desc = "Toggle terminal" })
			vim.keymap.set("n", "<leader>gg", function()
				Snacks.lazygit.open()
			end, { desc = "LazyGit" })
			vim.keymap.set("n", "<leader>co", function()
				toggle_agent_terminal("codex")
			end, { desc = "Codex" })
			vim.keymap.set("n", "<leader>cc", function()
				toggle_agent_terminal("claude")
			end, { desc = "Claude Code" })
			vim.keymap.set("n", "<leader>gS", function()
				Snacks.picker.git_status()
			end, { desc = "Git status" })
			vim.keymap.set("n", "<leader>gh", function()
				Snacks.picker.git_diff()
			end, { desc = "Git diff hunks" })
			vim.keymap.set("n", "<leader>gl", function()
				Snacks.picker.git_log()
			end, { desc = "Git log" })
			vim.keymap.set("n", "<leader>gL", function()
				Snacks.picker.git_log_file()
			end, { desc = "Git log (file)" })
			vim.keymap.set("n", "<leader>gw", function()
				local paths = {}
				for _, line in ipairs(vim.fn.systemlist("git worktree list --porcelain")) do
					local path = line:match("^worktree (.+)$")
					if path then
						table.insert(paths, path)
					end
				end
				vim.ui.select(paths, { prompt = "Worktree (tcd)" }, function(choice)
					if choice then
						vim.cmd.tcd(vim.fn.fnameescape(choice))
						vim.notify("tcd → " .. choice)
					end
				end)
			end, { desc = "Switch worktree (tcd)" })
			-- Buffers
			vim.keymap.set("n", "<leader>bd", function()
				Snacks.bufdelete()
			end, { desc = "Delete buffer" })
			vim.keymap.set("n", "<leader>bo", function()
				Snacks.bufdelete.other()
			end, { desc = "Delete other buffers" })
			-- Find: things you open
			vim.keymap.set("n", "<leader><leader>", function()
				Snacks.picker.files()
			end, { desc = "Find files" })
			vim.keymap.set("n", "<leader>ff", function()
				Snacks.picker.files()
			end, { desc = "Find files" })
			vim.keymap.set("n", "<leader>fb", function()
				Snacks.picker.buffers()
			end, { desc = "Buffers" })
			vim.keymap.set("n", "<leader>fr", function()
				Snacks.picker.recent()
			end, { desc = "Recent files" })
			vim.keymap.set("n", "<leader>fg", function()
				Snacks.picker.grep()
			end, { desc = "Live grep" })
			vim.keymap.set({ "n", "x" }, "<leader>fw", function()
				Snacks.picker.grep_word()
			end, { desc = "Grep word" })
			-- Search: editor state
			vim.keymap.set("n", "<leader>sb", function()
				Snacks.picker.lines()
			end, { desc = "Buffer lines" })
			vim.keymap.set("n", "<leader>sd", function()
				Snacks.picker.diagnostics()
			end, { desc = "Diagnostics" })
			vim.keymap.set("n", "<leader>sh", function()
				Snacks.picker.help()
			end, { desc = "Help pages" })
			vim.keymap.set("n", "<leader>sk", function()
				Snacks.picker.keymaps()
			end, { desc = "Keymaps" })
			vim.keymap.set("n", "<leader>sm", function()
				Snacks.picker.marks()
			end, { desc = "Marks" })
			vim.keymap.set("n", "<leader>sj", function()
				Snacks.picker.jumps()
			end, { desc = "Jumps" })
			vim.keymap.set("n", "<leader>su", function()
				Snacks.picker.undo()
			end, { desc = "Undo history" })
			vim.keymap.set("n", "<leader>sc", function()
				Snacks.picker.commands()
			end, { desc = "Commands" })
			vim.keymap.set("n", "<leader>s:", function()
				Snacks.picker.command_history()
			end, { desc = "Command history" })
			vim.keymap.set("n", "<leader>s/", function()
				Snacks.picker.search_history()
			end, { desc = "Search history" })
			vim.keymap.set("n", "<leader>sr", function()
				Snacks.picker.resume()
			end, { desc = "Resume" })
		end,
	},
}
