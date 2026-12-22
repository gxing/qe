/*
 *  messages.cc
 *
 *  Copyright (C) 1998	Jiann-Ching Liu
 */

#include "messages.h"

const char *chinese_message[] = {
    "需要block形式的标记区",
    "不能保存内部文件",
    "更换",
    "确定要修改[y/n/q/a]:",
    "与现存的标记区冲突",
    "您真得想退出吗?请打y或n",
    "文件打开错误",
    "本文件是读状态",
    "文件保存",
    "文件尚未命名",
    "文件名已在使用中",
    "新文件",
    "没有变更",
    "没有标记区",
    "没有已保存的标记区",
    "没有找到!",
    "没有找到! (Ctrl-G停止)",
    "内存不足!",
    "权限不足!",
    "跳出",
    "只读文件，强迫写入?请打y或n",
    "读取错误: 权限不足!",
    "从头搜索! (Ctrl-G停止)",
    "来源和目的冲突",
    "已保存太多标记区",
    "敲入一个字:",
    "不认识的命令",
    "请按ENTER选择，或是SPACE放弃",
    "命令行的历史记录: 请按ENTER选择，或是SPACE放弃"
};

const char *english_message[] = {
    "Block mark required",			     // MSG_BLOCK_MARK_REQ
    "Cannot save internal file",		     // MSG_CANT_SAVE_INTERNAL
    "Change it",				     // MSG_CHANGE_IT
    "Confirm change [y/n/q/a]:",		     // MSG_CONFIRM_CHANGE
    "Conflict with existing mark",		     // MSG_CONFLICT_EXIST_MARK
    "Do you really want to quit? Type y or n",	     // MSG_REALLY_QUIT
    "Error opening file",			     // MSG_ERROR_OPEN_FILE
    "File is read only",			     // MSG_READ_ONLY_FILE
    "File saved",				     // MSG_FILE_SAVED
    "Missing file name",			     // MSG_MESSING_FILE_NAME
    "Name already in use",			     // MSG_NAME_IN_USE
    "New file", 				     // MSG_NEW_FILE
    "No change",				     // MSG_NO_CHANGE
    "No marked area",				     // MSG_NO_MARKED_AREA
    "No marked blocks saved",			     // MSG_NO_MARK_SAVED
    "No match found!",				     // MSG_NO_MATCH_FOUND
    "No match found! ( Ctrl-G to stop )",	     // MSG_NO_MATCH_CTRL_G
    "Out of memory!",				     // MSG_OUT_OF_MEMORY
    "Permission Deny!", 			     // MSG_PERMISSION_DENY
    "Quit",					     // MSG_QUIT
    "Read-only file, write force? Type y or n",      // MSG_WRITE_FORCE
    "Reading error: Permission deny!",		     // MSG_READ_ERROR
    "Search wrapped! ( Ctrl-G to stop )",	     // MSG_SEARCH_WRAPPED
    "Source and target conflict",		     // MSG_S_T_CONFLICT
    "Too many marked blocks saved",		     // MSG_TOO_MANY_MARK_SAVE
    "Type a character:",			     // MSG_TYPE_A_CHARACTER
    "Unknow command",				     // MSG_UNKNOW_COMMAND
    "Press ENTER to select, and SPACE to quit",      // MSG_MENU_USAGE
    "Command History: Press ENTER to select, and SPACE to quit"       // MSG_CMD_HISTORY
};

