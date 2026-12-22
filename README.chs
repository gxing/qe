	   qe -- UNIX 版本的 PE2
	   ---------------------

一、关于 qe

    qe 是一个模仿 PE2 的编辑程序，叫 qe 的原因只是因为字母 Q 是排在 P 之后。
    和 DOS 不同的是，UNIX 没有那么多键可用，而且不同的 Terminal 的键码也略有
    不同。因此一些常用的 function 最好定义到 Control Key 或 Meta Key 上，以
    免不堪使用。

    QE 的网站在 http://www.cc.ncu.edu.tw/~center5/product/qe/


二、安装

    QE 是以 C++ 语言撰写的，除了到
    http://www.cc.ncu.edu.tw/~center5/product/qe/
    下载最新版的 QE 程序外，您需要在您的机器上先安装好下列软件:

    g++:       GNU C++ Compiler
	       参考版本 	     gcc-2.8.1.tar.gz
				     libstdc++-2.8.1.1.tar.gz
    ncurses:   GNU Curses
	       参考版本 	     ncurses-4.2.tar.gz

    将 QE 解开，看看 Makefile 是否有要修改的地方。运行

    make	  --> 进行编译
    make install  --> 进行安装


三、环境设置

    QE 在安装后是放在 /usr/local/bin 下，另外系统的 profile 及 help
    file 分别是 qe.pro 及 qe.hlp 都安装在 /usr/local/etc 下

    QE 的功能键定义是写在 qe.pro 档，或用户家目录的 .qerc 档。定义
    的方式和 PE2 非常的接近，请自行参考 PE2 的使用手册。

    QE 能以彩色的方式显示，但与使用的 Terminal 有关。如 Linux 或 FreeBSD
    的 console，xcin 的 crxvt 或其它支持彩色的 Terminal。但使用 crxvt 或
    其它具 color 能力的 X term 需要将 TERM 的环境变量设成 xterm-color、
    color_xterm 或 rxvt (各系统略有不同)。设置的方法是

    setenv TERM xterm-color	       -->  csh 或 tcsh

    TERM=xterm-color		       -->  sh、ksh、bash
    export TERM

    另外，您也可以利用 QE 的 Command Line option，改变 TERM 的设置，如:

    qe -t xterm-color

    不过，这种方式在某些平台不 Work

    可以用 Shell Scrip 来做，如

    --------------------------------------
    #!/bin/sh

    t=$TERM
    TERM=xterm-color
    export TERM

    qe "$@"

    TERM=$t
    export TERM
    -------------------------------------


四、运行 qe

    qe 有下列参数可供使用

      -h    看看 qe 有那些参数
      -t    设置 Terminal Type，如 qe -t xterm-color
      -p    指定 profile 取代 ~/.qerc

五、BUG

    当您发现 QE 程序有任何 BUG 时，请 Email 给 center5@cc.ncu.edu.tw
    以便在下一个版本更正。

六、profile 内容及临时的环境设置

    SET 系列

      set blankcompress on/off	(存盘时要不要把 space 压成 TAB)
	可在命令行下 [?b] 查找目前状态或在命令行临时修改设置


      set searchcase exact/any	(搜索或取代时是否忽略大小写)
	可在命令行下 [?s] 查找
	set searchcase exact   大小写区分
	set searchcase any     大小写不区分

      set big5 on/off/auto	(中文消息显示开关)
	可在命令行下 [?5] 查找
	set big5 on		中文消息
	set big5 off		英文消息
	set big5 auto		自动中英模式 (以 LANG 环境变量决定，只要是
				zh_TW 开头时，就设为中文，否则英文)

      set history-key none/up/down/both  (当光标在命令行时叫出历史命令的键)
	set history-key none	关闭
	set history-key up	向上键
	set history-key down	向下键
	set history-key both	上、下键

      set dir-sort-by name/time/size  (读目录时排序方式)
	set dir-sort-by name	依文件名排序
	set dir-sort-by time	依文件修改日期排序
	set dir-sort-by size	依文件大小排序


      set ctrl-k on/off
      set ctrl-q on/off
      set ctrl-x on/off

	因于 UNIX 上可利用的键少很多，因此 QE 允许用户以
	Ctrl-K (参考 joe 或 WordStar) 或 Ctrl-Q (参考汉书) 或
	Ctrl-X (参考 Emacs) 搭配其它键。搭配的键可以是英文本母或
	数字，分别以 k- q- x- 表示。如 k-q 代表 Ctrl-K Q
	而 def k-q = [quit] 则可以将 QE 定义如 JOE 一般的功能，
	但要 set ctrl-k on，但会失去 ctrl-k 的原有功能。

	在命令要查找目前这些功能开关状况可分别以 [?k]、[?q] 及 [?x]
	查找，也可在 Editing 状态下直接修改。


    DEF 系列

	def 或 d 的指令是用来定义按键的宏指令，如:
	def enter=[il][up][fn][down]
	临时写的宏也可直在命令行下，可立即生效 (但离开后不会被存下来)


七、命令行的指令

    1. 读档:	     e filename 或 edit filename

    2. 存盘:	     save  (目前不支持 save filename)

    3. 存盘并离开:   file

    4. 离开:	     quit 或 q 或 [quit]

    5. 改文件名:	     n filename 或 name filename

    6. 看目录:	     dir 或 dir path
		     dir 后可以光棒选做 cd 或读档的动作

    7. Shell:	     下 shell 可临时跳一个 shell 出来，下一些 shell 的命令
		     最后 exit 返回 QE

    8. 直接跳行号:   下 line 110 可直接跳到第 110 行

    9. 临时的宏:   一般而言，宏指令都是定义在功能键上，但也可在命令行直
		     接下宏指令

   10. 临时定义键:   在命令行临时修改某功能键的定义，如将 enter 键的功能
		     改为不插入一行，直接跳到下一行的开头，可下
		     def enter=[down]
		     另外定义功能键也可直接以键码来定义，比方说，原本您预期
		     用 Ctrl-Z 来删行，但按了 Ctrl-Z 出现
		     key code: [ 26 ] is not defined，则您可以下
		     d 26=[dl] 来达到目的，这种功能特别适合于一些 function
		     key: f1 ~ f12, home, end, pgup, pgdn 不 work 时。

   11. 临时修改环境: 用 set 指令可修改环境，如写 Makefile 一定要
		     set blankcompress on

   12. 搜索:	     l/abc/ 、 /abc 、 /abc/  往下搜索有 abc 字符串的地方
		     l/def/- 、 /def/-	      往上搜索有 def 字符串的地方
		     lak/a   、 l\k/\	      往下搜索有 k/ 字符串的地方
		      ^  ^	 ^  ^
		     l/abc/m  、 /abc/m       往下搜索在标记区有 abc 字符串的地方
		     l/abc/m- 、 /abc/m-      往上搜索在标记区有 abc 字符串的地方

   13. 搜索/取代:    c/abc/def/ 	      往下搜索有 abc 字符串改为 def
		     c#ab/#d\b# 	      往下搜索有 ab/ 字符串改为 d\b
		      ^   ^   ^
		     c/abc/def/-	      往上搜索有 abc 字符串改为 def
		     c/abc/dev/m	      往下搜索标记区有 abc 字符串改为 def
		     c/abc/def/-m	      往上搜索标记区有 abc 字符串改为 def

		     搜询到后，会出现如下的消息 (这个部份和 pe2 不同)
		     confirm change [y/n/q/a]:
		     Yes   按 y 表要 change，然后找下一个
		     No    按 n 表不改，然后找下一个
		     Quit  按 q 表不改，也不再找了
		     All   按 a 表全改，不要再问了

		     如果想在命令行下指令改全部而不要一个一个询问，则在
		     最后要加 * ，如:

		     c/abc/def/*


    注意: 目前搜索都是大小是否区分，由 searchcase 决定	!!!!


八、已支持的宏指令

    目前已支持的宏指令有 (上半部份与 PE2 兼容，下半部份则为 QE 自己的宏)

    指	 令		     缩写	     功 能 简 述
    ---------------------------------------------------------------------
    [backtab word]	     [bw]	    往回跳上个字
    [beep]		     [bp]	    发出 beep 声
    [begin line]	     [bl]	    到行的开头
    [begin mark]	     [bm]	    跳到 mark 区的开头
    [begin word]	     [wb]	    跳到字的开头
    [bottom]		     [bo]	    跳到文件的结束
    [bottom edge]	     [be]	    跳到屏幕最下一行
    [center line]	     [cl]	    将光标所在位置调整在中间
    [command toggle]	     [cg]	    命令区和数据区的切换
    [copy from command]      [cf]	    将命令行的数据拷贝到数据区
    [copy mark] 	     [cm]	    将标记区的数据拷贝到光标所在位置
    [copy to command]	     [ct]	    将光标所在数据区的内容拷贝到命令行
    [cursor command]	     [cc]	    跳到命令行
    [cursor data]	     [ca]	    跳到数据区
    [delete char]	     [dc]	    删除一个字符
    [delete line]	     [dl]	    删除一行
    [delete mark]	     [dm]	    删除标记区
    [down]		     [down]	    光标往下一格
    [edit]		     [e]	    编辑下个文件
    [end line]		     [el]	    光标移到一行的最后
    [end mark]		     [em]	    光标移到标记区的最后
    [end word]		     [we]	    光标移到字的结尾
    [erase begin line]	     [eb]	    删除光标以后的数据
    [erase end line]	     [ee]	    删除光标以前的数据
    [execute]		     [ex]	    运行命令行的命令
    [fill mark] 	     [fm]	    将标记区填入一个字
    [first nonblank]	     [fn]	    跳到光标所在行第一个非空白的字符
    [insert line]	     [il]	    插入一行
    [insert mode]	     [im]	    输入模式切换成插入模式
    [insert toggle]	     [it]	    切换输入模式
    [join]		     [jo]	    将下一行接到本行后面
    [left]		     [left]	    光标往左一格
    [lowercase] 	     [lc]	    将标记区的所有字转成小写
    [mark block]	     [mb]	    做 block 形式的标记区
    [mark line] 	     [ml]	    做行形式的标记区
    [move mark] 	     [mm]	    搬动标记区至光标位置
    [overlay block]	     [ob]	    用复盖的方式拷贝 block 形式的标记区
    [page down] 	     [pd]	    跳下一页
    [page up]		     [pu]	    跳上一页
    [pop mark]		     [po]	    从堆栈取出标记区
    [push mark] 	     [ps]	    将标记区放进堆栈
    [replace mode]	     [rm]	    输入模式切换成取代模式
    [right]		     [right]	    光标往右一格
    [rubout]		     [ro]	    删除光标前一个字符
    [scrolldown]	     [scrolldown]   屏幕上卷
    [scrollup]		     [scrollup]     屏幕下卷
    [scrollleft]	     [scrollleft]   屏幕左卷
    [scrollright]	     [scrollright]  屏幕右卷
    [shift left]	     [sl]	    将标记区数据往左推一格
    [shift right]	     [sr]	    将标记区数据往右推一格
    [split]		     [sp]	    将光标后的数据移到下一行
    [tab]		     [tb]	    跳到下个定位点
    [tab word]		     [tw]	    跳到下一个字
    [top]		     [to]	    跳到文件的开头
    [top edge]		     [te]	    跳到屏幕最上一行
    [undo]		     [ud]	    还原错误的输入
    [unmark]		     [um]	    取消标记区
    [up]		     [up]	    光标往上一格
    [uppercase] 	     [uc]	    将标记区的所有字转成大写
			     [?b]	    查找 blankcompress 的状态
			     [?s]	    查找 searchcase 的状态
    [quit]		     [quit]	    离开(不保存)
    [clear marks]	     [ck]	    清除标记堆栈
    ---------------------------------------------------------------------
    [kill line] 	     [kl]	  删除光标后的数据，若光标已在最后
					  则将下一行接上来
    [search]		     [search]	  QE 形式的数据搜索
    [menu]		     [menu]	  下拉式功能表
    [history]		     [history]	  叫出命令行历史记录
    [quit all]		     [quit all]   关闭所有档(不询问、也不保存)跳出 QE
    [file all]		     [file all]   保存所有被更动的文件，并离开
			     [?k]	  查找 Ctrl-K 的状态
			     [?q]	  查找 Ctrl-Q 的状态
			     [?x]	  查找 Ctrl-X 的状态
			     [?5]	  查找中文消息开关


九、尚未支持的 PE2 宏

    [backtab]
    [center in margins]
    [clear message]
    [demo end]
    [demo fast]
    [demo slow]
    [escape]
    [left edge]
    [left margin]
    [mark char]
    [next view]
    [next window]
    [paragraph margin]
    [print]
    [print mark]
    [redraw]
    [reflow]
    [right edge]
    [right margin]
    [split screen]
    [zoom window]
