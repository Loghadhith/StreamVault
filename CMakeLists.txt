cmake_minimum_required(VERSION 3.15)
project(StreamVault LANGUAGES C)

# Dependencies managed outside CMake via Nix (Go modules & Protobuf)
message(STATUS "CMake used for build orchestration & proto generation")

set(GO_CMD "go")
set(PROTOC_CMD "protoc")
set(PROTO_DIR "${CMAKE_SOURCE_DIR}/proto")
set(GENERATED_DIR "${CMAKE_BINARY_DIR}/generated")

file(MAKE_DIRECTORY ${GENERATED_DIR})

# Proto generation
file(GLOB PROTO_FILES "${PROTO_DIR}/*.proto")

add_custom_target(generate-protos
  COMMAND ${PROTOC_CMD}
    --go_out=${GENERATED_DIR}
    --go-grpc_out=${GENERATED_DIR}
    -I ${PROTO_DIR}
    ${PROTO_FILES}
  WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
  COMMENT "Generating Go code from Protobuf"
)

# Build Go binary
add_custom_target(build ALL
  COMMAND ${GO_CMD} build -o ${CMAKE_BINARY_DIR}/liftbridge-lite ./cmd
  DEPENDS generate-protos
  WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
  COMMENT "Building Go project"
)

# Clean target
add_custom_target(clean-all
  COMMAND ${GO_CMD} clean
  COMMAND ${CMAKE_COMMAND} -E remove_directory ${GENERATED_DIR}
  WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
)

