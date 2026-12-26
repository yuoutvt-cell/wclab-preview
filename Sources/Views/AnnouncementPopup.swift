// SPDX-License-Identifier: GPL-3.0-only
//
//  AnnouncementPopup.swift
//  开屏公告弹窗：公众号 / 抖音跳转 / 邮箱展示，底部「我已了解」关闭。
//  独立新增文件，只在 WCLabApp 入口以 overlay 挂载，不影响任何原有功能。
//

import SwiftUI
import UIKit

struct AnnouncementPopupView: View {
    /// 点「我已了解」后由外部关闭弹窗。
    var onDismiss: () -> Void

    private let douyinURL = URL(string: "https://v.douyin.com/EilPT7BabrE/")!

    var body: some View {
        ZStack {
            // 半透明遮罩：拦截点击，防止穿透到主界面。
            Color.black.opacity(0.45)
                .ignoresSafeArea()
                .contentShape(Rectangle())
                .onTapGesture { }

            VStack(spacing: 0) {
                VStack(spacing: 6) {
                    Text(verbatim: "欢迎关注")
                        .font(.title3.weight(.semibold))
                    Text(verbatim: "获取更新与使用帮助")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                .padding(.top, 24)
                .padding(.bottom, 18)

                VStack(spacing: 12) {
                    // 公众号
                    popupRow {
                        Image(systemName: "message.fill")
                            .font(.title3)
                            .foregroundStyle(Color.accentColor)
                            .frame(width: 28)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(verbatim: "公众号")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            Text(verbatim: "雪的果粉营地")
                                .font(.subheadline.weight(.medium))
                        }
                    }

                    // 抖音：整行可点，直接跳转
                    Button {
                        UIApplication.shared.open(douyinURL)
                    } label: {
                        popupRow {
                            Image(systemName: "music.note")
                                .font(.title3)
                                .foregroundStyle(Color.accentColor)
                                .frame(width: 28)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(verbatim: "抖音")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                Text(verbatim: "点击跳转主页")
                                    .font(.subheadline.weight(.medium))
                            }
                            Image(systemName: "arrow.up.right")
                                .font(.footnote.weight(.semibold))
                                .foregroundStyle(.secondary)
                        }
                    }
                    .buttonStyle(.plain)

                    // 邮箱
                    popupRow {
                        Image(systemName: "envelope.fill")
                            .font(.title3)
                            .foregroundStyle(Color.accentColor)
                            .frame(width: 28)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(verbatim: "邮箱")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            Text(verbatim: "0@0.com")
                                .font(.subheadline.weight(.medium))
                        }
                    }
                }
                .padding(.horizontal, 20)

                // 我已了解：点击关闭弹窗
                Button(action: onDismiss) {
                    Text(verbatim: "我已了解")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                }
                .buttonStyle(.borderedProminent)
                .tint(Color.accentColor)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                .padding(20)
            }
            .frame(maxWidth: 320)
            .background(Color(uiColor: .systemBackground),
                        in: RoundedRectangle(cornerRadius: 22, style: .continuous))
            .shadow(color: .black.opacity(0.2), radius: 24, y: 8)
            .padding(.horizontal, 32)
        }
    }

    /// 一行信息卡片：图标 + 标题/内容，样式与原工程卡片一致。
    @ViewBuilder
    private func popupRow<Content: View>(@ViewBuilder _ content: () -> Content) -> some View {
        HStack(spacing: 12) {
            content()
            Spacer(minLength: 0)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(uiColor: .secondarySystemGroupedBackground),
                    in: RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}