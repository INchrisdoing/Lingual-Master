# Lingual Master

## Table of Contents
1. [Overview](#overview)
2. [Product Spec](#product-spec)
3. [Wireframes](#wireframes)
4. [Video Showcase](#Video-Showcase)
5. [Schema](#Schema)

---

## Overview

### Description

**Lingual Master** is a game that i thought up of. its a language-learning app that helps users build vocabulary through interactive memory-style matching games. Users choose a language (e.g., Spanish, French, Japanese), flip cards to match words with their translations, and progress through levels while improving recall. The app transforms language learning into a fun, fast-paced experience, with daily practice, streaks, and unlockable word categories.

---

### App Evaluation

- **Category:**  
  Education / Game / Productivity

- **Mobile:**  
  Designed for mobile to utilize touch interactions, animations, haptic feedback, daily notifications, and short learning sessions. Sessions are 1–2 minutes, ideal for on-the-go learning.

- **Story:**  
  Lingual Master turns language learning into a personalized journey. The user starts as a beginner, unlocks vocabulary packs, levels up through mastery, and builds confidence through fun, interactive sessions.

- **Market:**  
  Target users include students, travelers, hobby learners, Duolingo fans, bilingual households, and anyone seeking a simple introduction to a new language. Appeals especially to younger audiences who enjoy game-based learning.

- **Habit:**  
  Designed for daily use. Users receive daily notifications, maintain streaks, and complete smaller “daily card packs.” The fast gameplay creates consistent engagement similar to Duolingo's streak mechanic.

- **Scope:**  
  The MVP focuses on vocabulary matching through a simple card memory game. Future potential includes multiple languages, additional categories, pronunciation audio, difficulty levels, achievements, and leaderboards.

---

## Product Spec

### 1. User Stories (Required and Optional)

#### Required Must-have Stories
- [x] User can select a language to learn.
- [x] User can view a word and show translation when prompted
- [x] User can complete a level and receive xp upon completion.
- [x] User can view basic progress (words learned or level completed).
- [x] User can restart or replay a game.

#### Optional Nice-to-have Stories
- [x] User can create a profile and save progress across sessions.
- User can unlock categories (animals, colors, verbs).
- User can listen to pronunciation audio for each word.
- User can track streaks and achievements.
- User can view a history of all mastered words.
- [x] User can compete on leaderboards.
- User can select difficulty (number of cards).
- User can play multiplayer mode.

---

### 2. Screen Archetypes

- **Language Selection Screen**
  - User chooses which language to practice.
  - Leads to category or game screen.

- **Home / Dashboard Screen**
  - Shows daily pack, streak, and progress.
  - User can start their daily practice.

- **Memory Game Screen**
  - Displays grid of cards for matching.
  - User flips cards and attempts to pair matches.

- **Results / Summary Screen**
  - Shows completion time, accuracy, and new words learned.
  - Allows replay or return to home.

- **Profile / Progress Screen (optional)**
  - Displays streaks, stats, badges, and vocabulary list.

---

### 3. Navigation

#### Tab Navigation
(if implemented)

- **Home**
- **Learn**
- **Profile**
- **Settings**

#### Flow Navigation

- **Language Selection Screen**
  → Category Selection or Game Screen

- **Home Screen**
  → Memory Game Screen

- **Memory Game Screen**
  → Results Screen

- **Results Screen**
  → Home or Replay

---


## Video Showcase

<div>
    <a href="https://www.loom.com/share/fcac0c6022b94e62b4b83638dd69429e">
    </a>
    <a href="https://www.loom.com/share/fcac0c6022b94e62b4b83638dd69429e">
      <img style="max-width:300px;" src="https://cdn.loom.com/sessions/thumbnails/fcac0c6022b94e62b4b83638dd69429e-fc892a09e89adb25-full-play.gif#t=0.1">
    </a>
  </div>

  https://youtu.be/z4238xJsOvo

## Wireframes



## Schema

### Models

#### User
| Property | Type | Description |
|----------|--------|----------------------------------------------|
| userId | String | Unique identifier |
| username | String | User’s display name |
| streak | Int | Consecutive practice days |
| level | Int | Experience or level tracking |
| createdAt | Date | Account creation date |

#### WordCard
| Property | Type | Description |
|----------|--------|----------------------------------------------|
| wordId | String | Unique ID |
| language | String | Target language (e.g., “Spanish”) |
| word | String | Word being learned |
| translation | String | English translation |
| audioURL | String | (Optional) pronunciation audio file |
| category | String | Category (e.g., verbs, animals) |

#### GameSession
| Property | Type | Description |
|----------|--------|----------------------------------------------|
| sessionId | String | Unique session ID |
| words | [WordCard] | Cards included in the round |
| score | Int | Score earned |
| timeSpent | Double | Time taken to complete |
| datePlayed | Date | Timestamp |

---

## Networking




