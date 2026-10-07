# Smoke tests for wrep (ultra-light watch/repeat).
# Part of wellutils by wellbou_

@test "wrep --help mentions --ns and exits 0" {
    run ./src/wrep --help
    [ "$status" -eq 0 ]
    [[ "$output" == *"--ns"* ]]
}

@test "wrep --version prints wrep" {
    run ./src/wrep --version
    [ "$status" -eq 0 ]
    [[ "$output" == wrep* ]]
}

@test "wrep without command exits 2" {
    run ./src/wrep
    [ "$status" -eq 2 ]
}

@test "wrep rejects zero interval" {
    run ./src/wrep 'echo hi' 0
    [ "$status" -eq 2 ]
}

@test "wrep rejects unknown flags" {
    run ./src/wrep --bogus 'echo hi'
    [ "$status" -eq 2 ]
}

@test "wrep repeats a command when piped" {
    run timeout 3 ./src/wrep -n 0.5 -- echo hi-wrep
    [ "$status" -eq 124 ]
    [[ "$output" == *"hi-wrep"* ]]
    (( $(grep -c '^==>' <<< "$output") >= 2 ))
}

@test "wrep --ns tags the header" {
    run timeout 2 ./src/wrep --ns -n 0.5 -- echo hi
    [ "$status" -eq 124 ]
    [[ "$output" == *"no-sleep"* ]]
}
