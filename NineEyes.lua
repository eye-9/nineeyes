-- NineEyes 2.303 | startup loader
local function run()
    local url="https://raw.githubusercontent.com/eye-9/nineeyes/c12e60a/NineEyesCore_2.303.lua"
    assert(type(loadstring)=="function","loadstring is unavailable")
    local source=game:HttpGet(url)
    assert(type(source)=="string" and #source>0,"Empty NineEyes response")
    local chunk,err=loadstring(source,"=NineEyesCore_2.303")
    assert(chunk,"NineEyes compilation failed: "..tostring(err))
    local ok,reason=chunk()
    assert(ok~=false,"NineEyes startup failed: "..tostring(reason))
end
local ok,err=xpcall(run,function(e)
    return debug and debug.traceback and debug.traceback(tostring(e),2) or tostring(e)
end)
if not ok then warn("NineEyes loader: "..tostring(err)) end
