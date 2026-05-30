import Foundation

enum TipContent {

    // MARK: - Week 1

    static let week1Tips: [Tip] = [
        Tip(title: "Become her gatekeeper",
            body: "Manage all visitors yourself. Ask everyone to text before coming. Keep visits under 30 minutes. It is completely okay — and encouraged — to say 'she's resting' indefinitely. She should never have to manage social expectations right now.",
            category: .physical, weeks: [1, 2]),
        Tip(title: "Say 'you did it' — not 'we did it'",
            body: "She carried and birthed a baby. That was hers. Acknowledge her specific experience directly: 'You were so strong,' 'What you went through was extraordinary.' Generic shared credit minimizes her.",
            category: .emotional, weeks: [1]),
        Tip(title: "Take everything except the feeding",
            body: "If she's breastfeeding, handle every other step: diaper changes, burping, resettling, swaddling. Bring the baby to her, take the baby after. This is not 'helping' — this is your job at 3 AM.",
            category: .physical, weeks: [1, 2, 3]),
        Tip(title: "Watch for fever above 100.4°F (38°C)",
            body: "Postpartum fever is a medical emergency. Uterine infection, wound infection, and mastitis all require immediate care. Don't wait to see if it passes — take her to the ER without hesitation.",
            category: .watchFor, weeks: [1, 2, 3]),
        Tip(title: "Don't ask — just do it",
            body: "Bring her water every single time she sits down to nurse. Make food without asking what she wants. Asking her to identify needs puts invisible labor on her. Anticipate, act, refill.",
            category: .emotional, weeks: [1, 2, 3, 4]),
        Tip(title: "Acknowledge the afterpains",
            body: "The uterus contracts for days after birth, especially during breastfeeding. These cramps can be as intense as labor contractions — especially after second or later babies. Ask if she needs a heating pad or pain medication.",
            category: .physical, weeks: [1]),
        Tip(title: "Protect her sleep above all else",
            body: "Sleep deprivation after a major physical trauma is dangerous. One four-hour uninterrupted block is more restorative than eight fragmented hours. Give her that block — tonight.",
            category: .physical, weeks: [1, 2]),
    ]

    // MARK: - Week 2

    static let week2Tips: [Tip] = [
        Tip(title: "The baby blues are real — don't minimize them",
            body: "Tearfulness, mood swings, and feeling overwhelmed in the first two weeks are caused by a massive hormonal crash — not weakness. Don't say 'you have so much to be grateful for.' Just hold her, listen, and let her feel it.",
            category: .emotional, weeks: [2]),
        Tip(title: "Understand 'touched out'",
            body: "After hours of a baby on her body, being touched by you — even affectionately — can feel genuinely overwhelming. This is not rejection. Give her physical space freely and let her come to you when she needs contact.",
            category: .emotional, weeks: [2, 3, 4]),
        Tip(title: "Take a full solo night shift",
            body: "One night a week, handle everything yourself: every wake-up, every feed (bottle of pumped milk if possible), every resettle. Tell her in advance so she can truly rest instead of listening anxiously.",
            category: .physical, weeks: [2, 3, 4]),
        Tip(title: "Don't compare her to other moms",
            body: "Never say 'my coworker's wife bounced right back' or 'the women in our family are tough.' Every postpartum experience is different. Comparison is not motivation — it is harm.",
            category: .communication, weeks: [2]),
        Tip(title: "Mastitis needs to be taken seriously",
            body: "If she develops a hard, hot, red patch on her breast along with flu-like symptoms, that is mastitis. She needs a doctor visit that day. It is painful and can escalate to a breast abscess if untreated.",
            category: .watchFor, weeks: [2, 3]),
        Tip(title: "Let her shower uninterrupted",
            body: "A shower without listening for the baby — even ten minutes — can reset her completely. Tell her 'I have the baby, take as long as you want.' Then keep that promise without knocking.",
            category: .physical, weeks: [2, 3]),
    ]

    // MARK: - Week 3

    static let week3Tips: [Tip] = [
        Tip(title: "Ask how she is — not just the baby",
            body: "Every visitor, every phone call, every question is about the baby. She is a person recovering from a major event. Ask her specifically: 'How are you feeling today? Not the baby — you.' Then actually listen.",
            category: .emotional, weeks: [3, 4]),
        Tip(title: "Know the difference: baby blues vs PPD",
            body: "Baby blues resolve by week two. If she is still persistently sad, disconnected from the baby, overwhelmed by anxiety, or feeling like a failure after week two, that requires a doctor's evaluation. Don't assume it will pass.",
            category: .watchFor, weeks: [3, 4, 6]),
        Tip(title: "Manage the household without being asked",
            body: "Laundry, dishes, grocery shopping, cleaning — do all of it independently. Not when asked, not when you notice it becoming a problem. Proactively. She should never have to see what needs to be done.",
            category: .physical, weeks: [3, 4]),
        Tip(title: "Social isolation is real and setting in",
            body: "The initial wave of visitors has stopped. She may be home alone all day with a baby who cannot respond. Text her during the day. Make sure she has adult conversation. Loneliness and PPD are closely linked.",
            category: .emotional, weeks: [3, 4]),
        Tip(title: "She may feel like she's lost herself",
            body: "The shift into motherhood can feel like an erasure of who she was before — her career, her body, her freedom, her identity. Acknowledge this loss. Tell her you see her as a full person, not just a mother.",
            category: .emotional, weeks: [3, 4, 6]),
        Tip(title: "Bond time means real solo coverage",
            body: "When you say 'I'll watch the baby so you can rest,' that means you handle it completely. No calling her back in because the baby won't stop crying. No updates unless it's an emergency. Complete handoff.",
            category: .bonding, weeks: [3, 4]),
    ]

    // MARK: - Week 4

    static let week4Tips: [Tip] = [
        Tip(title: "Attend the pediatric visit with her",
            body: "The one-month well-visit is overwhelming with questions, concerns, and a crying baby. Two parents are better than one. Be there, take notes, ask questions. Don't let her navigate the medical system alone.",
            category: .physical, weeks: [4]),
        Tip(title: "She has no maternal care until six weeks",
            body: "While the baby has multiple checkups, she often has no appointment of her own until the six-week mark. She may feel medically invisible. Ask her how she's physically recovering — take it seriously.",
            category: .watchFor, weeks: [4]),
        Tip(title: "Sleep deprivation is cumulative",
            body: "A month of interrupted sleep impairs judgment, emotional regulation, and memory as severely as being legally drunk. She is not being dramatic. She is operating under genuine cognitive impairment. Protect her rest.",
            category: .physical, weeks: [4]),
        Tip(title: "Compliment who she is, not just what she does",
            body: "She hears 'you're such a great mom.' Tell her she's funny, smart, interesting, or whatever she was before the baby arrived. Her identity outside of motherhood still matters — make sure she knows you see it.",
            category: .emotional, weeks: [4, 6]),
        Tip(title: "C-section recovery is still active at week four",
            body: "A C-section is major abdominal surgery. Internal healing takes 6–8 weeks minimum. She should not be lifting anything heavier than the baby, doing stairs excessively, or resuming normal activity. Take over.",
            category: .physical, weeks: [4]),
        Tip(title: "Watch for postpartum anxiety",
            body: "PPA is as common as PPD and often missed. Signs: racing thoughts about the baby dying, inability to sleep even when the baby is sleeping, checking on the baby constantly, persistent catastrophic thinking. This is treatable.",
            category: .watchFor, weeks: [4, 6, 8]),
    ]

    // MARK: - Week 6

    static let week6Tips: [Tip] = [
        Tip(title: "The six-week clearance is not a green light",
            body: "'Cleared' means the incision or perineum has healed. It says nothing about sleep debt, emotional readiness, hormone levels, or desire. Don't interpret medical clearance as expectation or permission.",
            category: .communication, weeks: [6]),
        Tip(title: "Sexual desire may not return for months",
            body: "Breastfeeding suppresses estrogen, causing vaginal dryness and reduced libido. Sleep deprivation kills desire. Emotional disconnection from her own body is common. Approach intimacy with zero expectation and total patience.",
            category: .communication, weeks: [6, 8]),
        Tip(title: "The PPD screening is not a formality",
            body: "At the six-week visit, her provider will screen for PPD. Take it seriously. If she screens positive, support her in following through on referrals. Her getting help is not weakness — it is you doing your job as her partner.",
            category: .watchFor, weeks: [6]),
        Tip(title: "Hair loss will alarm her",
            body: "Telogen effluvium — postpartum hair shedding — typically begins around weeks 8–12. It can be dramatic. Reassure her it is temporary and hormonal. Don't minimize it; it can genuinely affect her self-image.",
            category: .emotional, weeks: [6, 8]),
        Tip(title: "Encourage rest even after clearance",
            body: "She may feel pressure to 'bounce back' now that she's been cleared. Protect her from that pressure — from family, from social media, from herself. Full recovery takes months, not six weeks.",
            category: .emotional, weeks: [6]),
        Tip(title: "Take over the baby for a full afternoon",
            body: "Give her an entire afternoon with no responsibilities. She leaves the house or stays — her choice. You handle the baby completely. No updates. This is not a gift; it is necessary recovery time.",
            category: .selfCare, weeks: [6, 8]),
    ]

    // MARK: - Week 8

    static let week8Tips: [Tip] = [
        Tip(title: "Return-to-work anxiety is real",
            body: "If she is approaching a return to work, she is navigating grief about leaving the baby, anxiety about childcare, and the logistics of pumping at work. Don't leave any of that planning to her alone.",
            category: .communication, weeks: [8]),
        Tip(title: "Handle the childcare logistics",
            body: "Daycare research, waitlists, backup plans, drop-off and pickup arrangements — own this project. Present her with options rather than asking her to figure it out.",
            category: .physical, weeks: [8]),
        Tip(title: "Body image distress is not vanity",
            body: "Her body has changed in ways that may be permanent. The pressure to 'get her body back' is everywhere. Tell her specifically that you find her attractive. Mean it. Never, ever reference her pre-baby body as the goal.",
            category: .emotional, weeks: [8]),
        Tip(title: "PPD risk doesn't end at six weeks",
            body: "Postpartum depression can develop any time in the first year. New stressors — returning to work, weaning, sleep regressions — can trigger it. Keep watching. Keep asking.",
            category: .watchFor, weeks: [8, 12]),
        Tip(title: "Handle pumping equipment logistics",
            body: "If she is breastfeeding and returning to work, she needs a pumping space, a schedule, storage bags, a cooler, and a cleaning kit. Set all of this up before her first day back. It should require nothing from her.",
            category: .physical, weeks: [8]),
        Tip(title: "Your self-care is not optional",
            body: "You are also running on empty. Resentment builds when needs go unmet. Ask for what you need — time with friends, exercise, sleep — without guilt. Modeling self-care helps both of you.",
            category: .selfCare, weeks: [8, 12]),
    ]

    // MARK: - Week 12+

    static let week12Tips: [Tip] = [
        Tip(title: "The mental load is invisible and heavy",
            body: "She is tracking the baby's schedule, doctor appointments, developmental milestones, supplies, daycare communication, and a hundred other things — constantly, automatically. Ask to take ownership of specific domains, not just tasks.",
            category: .emotional, weeks: [12]),
        Tip(title: "Proactively ask — don't wait to be delegated to",
            body: "Asking 'what do you need me to do?' still puts the burden of knowing on her. Instead, say 'I'm handling dinner this week' or 'I've scheduled the four-month appointment.' Take, don't ask.",
            category: .communication, weeks: [12]),
        Tip(title: "Relationship strain peaks in year one",
            body: "Research consistently shows relationship satisfaction drops after the first baby, especially for mothers. This is normal — and it is recoverable. It requires attention, not ignoring. Check in on your relationship directly.",
            category: .communication, weeks: [12]),
        Tip(title: "Schedule her alone-time without her having to ask",
            body: "Tell her: 'Saturday morning is yours, I have the baby.' No negotiation, no asking if she wants it. She should not have to ask for time to herself — it should be given freely.",
            category: .selfCare, weeks: [12]),
        Tip(title: "PPD can still develop at three months",
            body: "Sleep regressions, weaning, returning to work — any of these can trigger PPD at three months or later. Don't declare victory. Keep watching. Keep asking.",
            category: .watchFor, weeks: [12]),
        Tip(title: "Thank her specifically",
            body: "Tell her one specific thing she did recently that you noticed and appreciate. Not 'you're a great mom' — that's abstract. 'I saw how patient you were at 4 AM — that was hard and you handled it beautifully.' Specificity matters.",
            category: .emotional, weeks: [12]),
    ]

    // MARK: - Universal (all weeks)

    static let universalTips: [Tip] = [
        Tip(title: "Put your phone down when she's talking",
            body: "Undivided eye contact and attention is one of the rarest things you can offer right now. Five minutes of genuine presence resets the emotional temperature of the whole day.",
            category: .communication),
        Tip(title: "Your self-care is non-negotiable",
            body: "Sleep deprivation, stress, and grief hit new dads too. Neglecting yourself makes you worse at this. Exercise, sleep, social connection — these make you a better partner and father, not a selfish one.",
            category: .selfCare),
        Tip(title: "Know the PPD warning signs by heart",
            body: "Persistent sadness past two weeks, inability to bond with the baby, intrusive thoughts about harm, feeling like she or the baby would be better off without her. These require professional help immediately — not 'let's see if it gets better.'",
            category: .watchFor),
        Tip(title: "Skin-to-skin with the baby is your job too",
            body: "Hold the baby skin-to-skin on your chest. This regulates the baby's temperature, builds your bond, and gives her a genuine break. It is not 'babysitting' — it is fathering.",
            category: .bonding),
        Tip(title: "Learn the baby's cues yourself",
            body: "Don't ask her 'is the baby hungry or tired?' Observe. Learn. Develop your own read on what the baby needs. The goal is two parents who know this baby — not one expert and one assistant.",
            category: .bonding),
        Tip(title: "Narrate what you're doing",
            body: "When you take the baby, say 'I've got this — go rest.' When you handle the kitchen, say 'I'm making dinner, don't worry about it.' The narration lets her actually let go instead of staying on alert.",
            category: .communication),
        Tip(title: "Express gratitude for what she's doing",
            body: "Breastfeeding, healing, regulating a newborn's nervous system — all of this is enormous physical and emotional work. Name it. 'What you are doing is incredibly hard, and I see it.'",
            category: .emotional),
    ]

    // MARK: - All tips combined

    static let allTips: [Tip] = week1Tips + week2Tips + week3Tips + week4Tips
                                + week6Tips + week8Tips + week12Tips + universalTips

    static let fallbackTip = Tip(
        title: "Check in right now",
        body: "Put down your phone, find her, make eye contact, and ask: 'How are you really doing?' Then just listen without offering solutions.",
        category: .emotional
    )
}
