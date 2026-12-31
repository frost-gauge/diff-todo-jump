local file, hits = "", 0
for line in io.stdin:lines() do
  local next_file = line:match("^%+%+%+ b/(.+)")
  if next_file then
    file = next_file
  elseif line:match("^%+.*TODO") or line:match("^%+.*rotate") then
    hits = hits + 1
    io.write(file .. ": " .. line:sub(2) .. "\n")
  end
end
os.exit(hits > 0 and 1 or 0)