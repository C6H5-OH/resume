\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{resume}[2015/05/25 An elegant Résumé class]
\LoadClass[11pt]{article}

% disable indent globally
\setlength{\parindent}{0pt}
% use xifthen
\RequirePackage{xifthen}
% use fontawesome
\RequirePackage{fontawesome}
% use xcolor for customizing color
\RequirePackage[usenames,dvipsnames]{xcolor}
% loading fonts
\RequirePackage{fontspec}
% Main document font
\setmainfont[
  Path = fonts/Main/ ,
  Extension = .otf ,
  UprightFont = *-regular ,
  BoldFont = *-bold ,
  ItalicFont = *-italic ,
  BoldItalicFont = *-bolditalic ,
  SmallCapsFont = Fontin-SmallCaps
]{texgyretermes}

\RequirePackage[
	a4paper,
	left=0.7in,
	right=0.7in,
	top=0.50in,
	bottom=0.5in,
	nohead
]{geometry}

\RequirePackage{titlesec}
\RequirePackage{enumitem}
\setlist{noitemsep} % removes spacing from items but leaves space around the whole list
%\setlist{nosep} % removes all vertical spacing within and around the list
\setlist[itemize]{topsep=0.25em, leftmargin=1.5pc}
\setlist[enumerate]{topsep=0.25em, leftmargin=1.5pc}
\RequirePackage[super]{nth}

\titleformat{\section}         % Customise the \section command 
  {\Large\scshape\raggedright} % Make the \section headers large (\Large),
                               % small capitals (\scshape) and left aligned (\raggedright)
  {}{0em}                      % Can be used to give a prefix to all sections, like 'Section ...'
  {}                           % Can be used to insert code before the heading
  [\titlerule]                 % Inserts a horizontal line after the heading
\titlespacing*{\section}{0cm}{*1}{*1}

\titleformat{\subsection}
  {\large\raggedright}
  {}{0em}
  {}
\titlespacing*{\subsection}{0cm}{*1}{*0.5}

% ====================================================================
%  自定义命令
% ====================================================================

% section / subsection 直接使用方式：
%
%  大标题（有底部横线），标题左对齐，日期右对齐：
%    \section{教育背景 \hfill 2020 - 2024}
%  不需要日期可省略 \hfill：
%    \section{教育背景}
%
%  子标题（无横线），标题左对齐，日期右对齐：
%    \subsection{\textbf{公司名}，职位 \hfill 2024.01 - 至今}
%  加 logo：在标题前插入 \includegraphics，用 \hspace 加间距：
%    \subsection{\includegraphics[height=1.2em, valign=c]{images/logo.png}\hspace{0.5em}\textbf{公司名}，职位 \hfill 2024.01 - 至今}
%  不需要 logo 则不加 \includegraphics 那部分即可

% 单行左右对齐布局，左内容左对齐，右内容右对齐，无标题样式
% 用法：\datedline{期望职位：工程师}{期望城市：北京}
\newcommand{\datedline}[2]{%
  {\par #1 \hfill #2 \par}%
}

% 居中显示姓名，大号小型大写字母
% 用法：\name{张三}
\newcommand{\name}[1]{
  \centerline{\Huge\scshape{#1}}
  \vspace{1.2ex} % 姓名下方间距，可调整
}

% 居中显示联系方式，自动加"手机："和"邮箱："前缀，中间用圆点分隔
% 用法：\contactInfo{(+86) 13800138000}{zhangsan@example.com}
\newcommand{\contactInfo}[2]{
  \centerline{\sffamily\large{\ 手机：{#1} \textperiodcentered\ \ 邮箱：{#2}}}
  \vspace{1.2ex} % 联系信息下方间距，可调整
}

% 居中显示附加信息，最多4项，用圆点分隔
% 不填的项留空 {} 即可，不能省略花括号；如需两行信息，调用两次
% 用法：\otherInfo{性别：男}{籍贯：北京}{}{}
\newcommand{\otherInfo}[4]{
  \centerline{\sffamily\large{\ {#1}}
    \ifthenelse{\isempty{#2}}%
      { } % if {#2} is empty
      {\textperiodcentered\ \ {#2} }
    \ifthenelse{\isempty{#3}}%
      { } % if {#3} is empty
      {\textperiodcentered\ \ {#3} }
    \ifthenelse{\isempty{#4}}%
      { } % if {#4} is empty
      {\textperiodcentered\ \ {#4} }
  }
  \vspace{0.7ex} % 附加信息下方间距，可调整
}

% 在页面右侧显示证件照，照片必须放在 images/you.jpg
% 参数为照片宽度占页面宽度的比例，如 0.15 表示 15%；不需要照片则不调用此命令
% 用法：\yourphoto{0.15}
\newcommand{\yourphoto}[1]{
  \hfill \smash{\includegraphics[width={#1}\paperwidth]{images/you.jpg}}
}

% 斜体角色 + 普通描述，用于职位/角色说明
% 用法：\role{前端工程师}{负责核心模块开发}
\newcommand{\role}[2]{
  {\par \textit{#1} ~ #2 \par}
  \vspace{0.5ex} % 角色下方间距，可调整
}

% 技能证书条目，证书名左对齐，备注居中，日期右对齐
% 备注可填等级、分数等，不需要则留空 {}
% 用法：\certificate{CET-6}{580分}{2023.06}
% 用法：\certificate{计算机二级}{优秀}{2022.09}
% 用法：\certificate{驾驶证C1}{}{2021.03}
\newcommand{\certificate}[3]{
  {\par #1 \hfill #2 \hfill #3 \par}
  \vspace{0.2ex} % 证书条目下方间距，可调整
}

% 获奖经历条目，奖项名左对齐，颁发机构居中，日期右对齐
% 颁发机构不需要则留空 {}
% 用法：\award{国家奖学金}{教育部}{2022.10}
% 用法：\award{数学建模竞赛一等奖}{}{2023.11}
\newcommand{\award}[3]{
  {\par #1 \hfill #2 \hfill #3 \par}
  \vspace{0.2ex} % 获奖条目下方间距，可调整
}

% ====================================================================
%  页面布局参数
% ====================================================================
%
%  页边距（第28-35行 geometry 宏包）：
%    left=0.7in, right=0.7in, top=0.50in, bottom=0.5in
%
%  列表缩进（第41行）：
%    leftmargin=1.5pc
%
%  列表间距（第39-41行）：
%    topsep=0.25em    列表与上下文的间距
%    noitemsep         列表项之间无额外间距
%
%  section 标题间距（第51行）：
%    titlespacing*{\section}{0cm}{*1}{*1}
%                              左缩进  上间距  下间距
%
%  subsection 标题间距（第57行）：
%    titlespacing*{\subsection}{0cm}{*1}{*0.5}
%                               左缩进  上间距  下间距
