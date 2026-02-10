
local pid = getProcessIDFromProcessName("Cyberpunk2077.exe")

if pid then
  openProcess(pid)

	--local value2 = readInteger("Cyberpunk2077.exe")
	--print("Value:", value2)
	
local script = [[
[ENABLE]
aobscanmodule(aobgetplayerpointer,Cyberpunk2077.exe,41 B8 11 00 00 00 48 8B 01 * 8B * * * 00 00 * 8B * * * 8D * 24 * 83 64 24 * 00 * 89) // should be unique
alloc(newmem,$1000,aobgetplayerpointer)
label(code)
label(return)
label(isplayerpointer)
registersymbol(isplayerpointer)

newmem:
  mov [isplayerpointer],1
code:
  mov r8d,00000011
  jmp return

newmem+400:
isplayerpointer:
dd 0

aobgetplayerpointer:
  jmp newmem
  nop
return:
registersymbol(aobgetplayerpointer)

[DISABLE]
aobgetplayerpointer:
  db 41 B8 11 00 00 00

dealloc(newmem)
]]

local ok, err = autoAssembleCheck(script, false, false)
if ok then
  print("Script is valid")
else
  print("Syntax error:", err)
end	
	
	
	
local symAddr = getAddress("isplayerpointer")
print(string.format("MySymbol = 0x%016X", symAddr))	
	

end

