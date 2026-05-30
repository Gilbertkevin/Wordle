import Foundation

enum PostpartumContent {

    static let allWeeks: [PostpartumWeek] = [
        week1, week2, week3, week4, week6, week8, week12
    ]

    static func week(for weeksPostpartum: Int) -> PostpartumWeek {
        switch weeksPostpartum {
        case 1:       return week1
        case 2:       return week2
        case 3:       return week3
        case 4:       return week4
        case 5, 6:    return week6
        case 7, 8:    return week8
        default:      return week12
        }
    }

    // MARK: - Week 1

    static let week1 = PostpartumWeek(
        id: 1,
        weekLabel: "Week 1",
        momExperiences: [
            "Uterine contractions (afterpains) as the uterus shrinks — intensified by breastfeeding",
            "Heavy vaginal bleeding (lochia), heavier than a normal period",
            "Perineal soreness or C-section incision pain; sitting and walking are difficult",
            "Breast engorgement and nipple tenderness as milk comes in on days 3–5",
            "Extreme exhaustion from labor, blood loss, and broken sleep",
            "Emotional roller coaster: tears, elation, and overwhelm within the same hour",
            "Night sweats as postpartum hormones drop rapidly",
            "Possible hemorrhoids or perineal swelling",
        ],
        dadTips: TipContent.week1Tips + TipContent.universalTips,
        emotionalFocus: "She just did something extraordinary. Tell her so, specifically.",
        physicalFocus: "Take over everything — she should focus only on healing and feeding."
    )

    // MARK: - Week 2

    static let week2 = PostpartumWeek(
        id: 2,
        weekLabel: "Week 2",
        momExperiences: [
            "Lochia lightens to pink or brown but continues",
            "Baby blues peak around days 3–5 and typically resolve by day 10–14",
            "Breastfeeding may be painful as latch is established; nipple cracking is common",
            "Sleep deprivation is accumulating and affecting mood, memory, and judgment",
            "Perineal or C-section incision pain is still significant",
            "'Touched out' feeling — constant physical contact with the baby can feel overwhelming",
            "Possible onset of mastitis if breastfeeding",
        ],
        dadTips: TipContent.week2Tips + TipContent.universalTips,
        emotionalFocus: "Baby blues are real, hormonal, and expected. Listen — don't fix.",
        physicalFocus: "Give her one complete 4-hour uninterrupted sleep block per day."
    )

    // MARK: - Week 3

    static let week3 = PostpartumWeek(
        id: 3,
        weekLabel: "Week 3",
        momExperiences: [
            "Baby blues should be resolving; persistent sadness may be the start of PPD",
            "Breastfeeding is establishing but cluster feeding can feel relentless",
            "Energy is slightly returning but stamina remains very low",
            "Physical recovery continues; C-section moms still restricted from lifting",
            "Social isolation deepens — the initial visitors have stopped coming",
            "Identity shift intensifies: she may feel she has lost her sense of self",
            "Anxiety about 'doing it right' is common",
        ],
        dadTips: TipContent.week3Tips + TipContent.universalTips,
        emotionalFocus: "Ask how she is — not just how the baby is. They are different questions.",
        physicalFocus: "Manage all household tasks independently so she never needs to ask."
    )

    // MARK: - Week 4

    static let week4 = PostpartumWeek(
        id: 4,
        weekLabel: "Week 4",
        momExperiences: [
            "Baby has its first well-visit; mom typically has no appointment until six weeks",
            "Lochia should be tapering to minimal discharge or stopping",
            "Breastfeeding supply is regulating; growth spurts increase cluster feeding",
            "Anxiety about parenting decisions often peaks around now",
            "C-section restrictions (no lifting, limited activity) still apply",
            "Four weeks of cumulative sleep deprivation takes a serious toll",
            "She may feel pressure to 'have it together' by now — she doesn't need to",
        ],
        dadTips: TipContent.week4Tips + TipContent.universalTips,
        emotionalFocus: "Acknowledge who she is beyond being a mother. Her identity matters.",
        physicalFocus: "Attend the one-month pediatric visit with her — she shouldn't go alone."
    )

    // MARK: - Week 6

    static let week6 = PostpartumWeek(
        id: 6,
        weekLabel: "Weeks 5–6",
        momExperiences: [
            "Six-week OB or midwife checkup — the first postpartum maternal care appointment",
            "PPD screening administered at the visit",
            "May be 'cleared' for sexual activity, but desire varies widely and is often absent",
            "Hair loss begins (telogen effluvium) — can be alarming",
            "Breastfeeding may feel more natural but supply and pumping pressure persist",
            "Exercise may be reintroduced, but 'cleared' does not mean 'fully recovered'",
            "Returning to work may be approaching, adding significant anxiety",
        ],
        dadTips: TipContent.week6Tips + TipContent.universalTips,
        emotionalFocus: "Sexual readiness returns on her timeline, not the calendar's.",
        physicalFocus: "Cleared for activity doesn't mean recovered. Protect her rest."
    )

    // MARK: - Week 8

    static let week8 = PostpartumWeek(
        id: 8,
        weekLabel: "Weeks 7–8",
        momExperiences: [
            "If returning to work, anxiety about leaving the baby and childcare logistics",
            "Body image distress is common; the body has changed permanently",
            "Breastfeeding at work is logistically demanding and emotionally complex",
            "PPD risk remains elevated — it doesn't end at six weeks",
            "Postpartum anxiety may manifest as inability to sleep even when the baby sleeps",
            "The relationship between partners is under significant strain",
        ],
        dadTips: TipContent.week8Tips + TipContent.universalTips,
        emotionalFocus: "Co-plan the return to work. Don't leave the logistics to her alone.",
        physicalFocus: "Own the childcare research, daycare setup, and pumping logistics."
    )

    // MARK: - Week 12+

    static let week12 = PostpartumWeek(
        id: 12,
        weekLabel: "3 Months +",
        momExperiences: [
            "Three months of accumulated sleep deprivation — the exhaustion is normalized but still real",
            "The invisible mental load (tracking everything about the baby) is at its peak",
            "Relationship strain is statistically highest in the first year postpartum",
            "PPD can develop at any point in the first year — new stressors can trigger it",
            "Social comparison from social media worsens body image and parenting confidence",
            "She may feel guilty about not loving every moment of motherhood",
            "Her career identity and professional confidence may be wavering",
        ],
        dadTips: TipContent.week12Tips + TipContent.universalTips,
        emotionalFocus: "Take initiative — don't wait to be delegated to.",
        physicalFocus: "Schedule her alone-time proactively. She shouldn't have to ask."
    )
}
