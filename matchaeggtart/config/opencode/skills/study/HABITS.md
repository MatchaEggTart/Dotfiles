# 个人画像

这个文件记录**对这个人有效的教法**，跨所有工作区共用。每开一课先读它。

## 规则（给 agent）

- **没有锚点不写。** 每条必须指向一个发生过的事件：课、learning record、用户原话。
  你自己的判断不算证据。锚点要带工作区前缀（`maths-notes/learning-records/0005-...`）。
- **计划、偏好、产物不是证据。** 写了要标 `证据强度`，别混进被验证过的规律里。
- **攒够三条同类证据再升级。** 不足就先写进下面的 `## 候选`，别急着升级，也别只留在
  learning record 里 —— 那里没人往回翻。
- **和 MISSION 冲突时，MISSION 赢。** 那说明这条其实是某个工作区的内容策略，
  搬回那个工作区，这里标 `superseded`。
- **不删，只作废。** 不成立了就标 `superseded by LR-NNNN`，保留原文。
- **这里不是日记。** 不要记录「第几课上了什么」，那也是 learning record 的事。

条目格式：

```md
**<一句话概括这条习惯>**
<为什么有效 / 怎么用它，一到两句。>
证据：<锚点，带工作区前缀>
证据强度：观察 | 计划 | 偏好 | 产物
状态：active
```

## 候选

不够三条、但已经出现了的规律放这里。凑满三条就移进下面的正式段落，锚点一起搬走。
每条写 `证据强度` 和 `进度：n/3` 两行，别挤成一行。

**把「该背的规则」换成「可执行的动作」**
方向/符号类错误背口诀没用，换成一步能自己算出答案的动作，错了立刻能发现。
证据：`maths-notes/learning-records/0005-lines-fail.md`（斜率「算完两秒回代」）、
`maths-notes/learning-records/0006-common-functions-fail.md`（平移「追关键点」、端点「代两个大数」）
证据强度：观察
进度：2/3

**「不熟」和「不知道」要分开处理**
不熟加限时，不知道加补课。用错药比不治更贵。
证据：`maths-notes/learning-records/0005-lines-fail.md`（1.5 结案：修掉「不知道」之后速度自己回来）、
`maths-notes/learning-records/0002-inverse-functions-pass.md`（不是不会，是慢 → 构造题加时限）
证据强度：观察
进度：2/3

**不会就直接说不会，这个行为要保护**
他遇到不会的题会写「不懂」，不蒙、不空着。别把它当态度问题纠正。
证据：`maths-notes/learning-records/0003-composition.md`
证据强度：观察
进度：1/3

**中间值当最终答案 → 写成分式，别在脑子里分步**
两次把算式里的中间值（x 差或 y 差）当成最终答案。共同点：没把 m 当一个分式看。
证据：`maths-notes/learning-records/0005-lines-fail.md`（1.5-1 答 2、1.5-15 答 6）
证据强度：观察
进度：2/3

**验收不能只看正确率**
选择题会被位置惯性污染；答对也不等于用对方法。判断题附一句话理由，概念优先用符号输入或填空验证。
证据：`maths-notes/learning-records/0004-parity.md`、`maths-notes/learning-records/0002-inverse-functions-pass.md`
证据强度：观察
进度：2/3

**判分要接受等价写法，别把格式判成错**
他写过程（整条等式）、把数写成坐标，都被严格判分器误判过。数学上等价就是对的。
证据：`maths-notes/learning-records/0001-functions-pass.md`（6/7 实为 7/7）、
`maths-notes/learning-records/0005-lines-fail.md`（`(0,-7)` 被判错）
证据强度：观察
进度：2/3

**用户自述的卡点只是线索，真实卡点看记录**
他觉得慢，但不知道慢在流程上；他说「6-2 算成 3」，真问题却是把中间值当答案。逐题耗时和原话比自述准。
证据：`maths-notes/learning-records/0002-inverse-functions-pass.md`、`maths-notes/learning-records/0005-lines-fail.md`
证据强度：观察
进度：2/3

**错答是另一题的正确答案 → 索引错 → 复习按「易混对」成组**
知识在，只是索引错了。以后复习把易混的成对出，而不是单题重复。
证据：`maths-notes/learning-records/0005-lines-fail.md`
证据强度：观察
进度：1/3

## 通用

**数学按需补，不做系统课**
系统补数学会显著拖慢进度；只在卡住时补，且只补当前阶段真正用得到的那几块。
证据：`ai-notes/docs/ai-roadmap.md` §2「数学怎么补」明确写「不做系统数学课……卡住才补」
证据强度：计划
状态：superseded by `ai-notes/MISSION.md` 的「约束」——
这是 ai-notes 的内容策略，不是跨工作区的教法；`maths-notes` 的 mission 恰恰是系统补微积分。

**术语必须中英对照，必要时带法语**
概念没有丢，只是换了语言；术语桥能把「法语概念」接回「英文术语」。
证据：`ai-notes/docs/ai-roadmap.md` 的「中 / 英 / 法 术语桥」、`ai-notes/AGENTS.md` 的「术语」一节
证据强度：偏好
状态：active

**先给可运行的最小数值例子，再给规则**
规则先讲、例子后补，会变成「读着懂、写不出」；反过来先跑通一个最小例子，规则才有落点。
证据：`ai-notes` 提交 `b367a31`「只够读 engine.py 的最小微积分（斜率 + 五条规则 → 对应代码行）」
证据强度：产物 —— 只有「写了这个文件」，没有「用户跑通 / 答对」的记录。
该工作区紧随其后的唯一一条 LR 记的是用户仍把 f(3)=9 当斜率，这条画像未被验证，
留着但别当定论。
状态：active

## 数学

（待累积）

## AI

（待累积）

## 其它

（待累积）
