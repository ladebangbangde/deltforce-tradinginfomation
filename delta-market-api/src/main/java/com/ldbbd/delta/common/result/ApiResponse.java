package com.ldbbd.delta.common.result;

import java.time.LocalDateTime;

public record ApiResponse<T>(int code, String message, T data, LocalDateTime lastUpdateTime) {

    public static <T> ApiResponse<T> success(T data) {
        return new ApiResponse<>(0, "OK", data, LocalDateTime.now());
    }

    public static <T> ApiResponse<T> success(T data, LocalDateTime lastUpdateTime) {
        return new ApiResponse<>(0, "OK", data, lastUpdateTime);
    }

    public static <T> ApiResponse<T> failure(int code, String message) {
        return new ApiResponse<>(code, message, null, LocalDateTime.now());
    }
}
