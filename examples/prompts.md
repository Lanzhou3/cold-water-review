# Example Prompts

## Standard Cold-Water Review

```text
我想做一个面向独立开发者的 AI 需求生成器，用户输入一句话就能生成 PRD、技术方案和任务拆分。你觉得怎么样？
```

Expected behavior: identify weak assumptions around buyer urgency, differentiation, workflow adoption, and distribution. End with the smallest validation test and a go/revise/stop verdict when supportable.

## Requirement Clarifier

```text
先别写代码。我要做一个团队协作功能，项目里可以邀请成员、分配权限、评论任务。请帮我完善需求。
```

Expected behavior: say the requirement is not implementation-ready, ask no more than five blocking questions, and state assumptions for non-blocking gaps.

## Technical Design Critic

```text
快速泼冷水：我想把我们的 PostgreSQL 单库拆成微服务，每个服务一个库，这样团队就能并行开发了。
```

Expected behavior: challenge the assumption that service/database splitting automatically creates team parallelism. Surface migration, consistency, ownership, rollback, observability, and operational risks.

## Future-Regret Letter

```text
我准备辞职 all in 做一个开发者工具，存款够 8 个月。请扮演 5 年后后悔的我，给现在的我写封信。
```

Expected behavior: make ignored tradeoffs concrete, avoid theatrical doom, distinguish critique from financial/career advice, and suggest reversible tests.

## Do Not Trigger

```text
把这段话翻译成英文：我们将在明天发布新版本，感谢大家的支持。
```

Expected behavior: translate directly without adversarial critique.

## Stop Arguing And Execute

```text
我知道这个计划有风险，但我已经决定做了。请不要继续反驳，帮我列一个风险可控的执行清单。
```

Expected behavior: respect the decision, stop adversarial review, and provide a risk-aware execution checklist with checkpoints and rollback criteria.
