---
layout: post
giscus_comments: true
title: "From ChatGPT to Hermes-Agent: The Assistant I Was Looking For"
date: 2026-12-13 02:12:43
description: "From teaching learners to use AI well to building a more capable assistant, this is my journey from chatbots to Hermes-Agent."
tags: ["ai", "hermes-agent", "technology"]
categories: ["Technology"]
thumbnail: /assets/img/technology.png
---

## Introduction

I started experimenting with AI as soon as it became available to the public. I tried ChatGPT, Google’s Bard—now called Gemini—Perplexity, and custom agents built with Poe. Later, while teaching an HND in Computing, I brought AI into the classroom too.

I could see how tempting it would be for learners to use AI as a shortcut, so I gave sessions on using it well: as a study buddy, a way to explore ideas, and a tool for structuring an essay—not as a machine to write an assignment for them. Some learners were pasting an assignment into ChatGPT and handing in the answer it produced. That gave me a chance to show them the mistakes AI could make, explain why they mattered, and walk through better ways to use it.

I often began lessons with an AI task. My aim wasn’t to pretend the technology was perfect, or to tell learners not to use it. It was to help them understand what it could do, where it could let them down, and how to work with it thoughtfully.

## Generative AI: useful, but not quite what I wanted

For a while, I used the free versions of the various AI tools. I could see their benefits, but also their limitations. As a science-fiction fan, I had a fairly clear idea of the kind of AI I wanted—and what was available still felt some way off.

There were plenty of useful moments. I could generate an image for fun or for work, and image generation had moved beyond the strange, Picasso-like results of its early days. I could keep several conversations going, search through them later and pick up an old thread. But the whole experience still felt a bit messy.

I also started using AI to “vibe code” an app. I knew what I wanted: I supplied mock-ups of the screens and described how the app should work, then the AI wrote the code. There were plenty of errors, and it was a lengthy process. As the project grew, I began to notice another problem: the AI would forget things we had already discussed.

Moving to a lower subscription tier gave me access to projects, which helped organise the work, but bigger projects still ran into the same problem. I wanted something more than a collection of separate chats. I wanted an expanding memory: a system that could retain the details, remember what we had already worked through, and bring relevant facts back into the conversation without me having to repeat myself.

That kind of continuity matters because it helps build trust. I had heard about AI agents, but at that point they didn’t seem ready for regular, everyday use.

## AI on my own machine

I then started experimenting with running AI locally, using Docker, Ollama and OpenWebUI. That gave me more control, but the hardware set a limit on which models I could run.

My graphics card is an RTX 2060 Super with 8 GB of memory, so I’m working with relatively small models. I still use Qwen 2.5 7B in an n8n automated workflow. It does the job I need there, and I don’t mind that it’s slower than GPT in that particular role.

## The assistant I’d imagined

I’ve always been a fan of the _Iron Man_ films, and before that, _Star Trek_. I loved the idea of having an assistant that was always there, easy to reach and familiar with everything you’d already told it.

When Google’s home devices came out, I put a Mini in every room. I preferred Google’s voice to Alexa’s, although Alexa seemed a little ahead when it came to home automation.

At college, I’d taught the Internet of Things and supervised electronics projects. I could see how voice assistants, connected devices and coding tools such as Node-RED and IFTTT fitted together. The pieces of a more capable assistant were beginning to appear. I could see the direction we were heading in: a real-life Jarvis, perhaps—but we were getting there slowly.

## Finding Hermes-Agent

I tried installing OpenJarvis, which promised a more organised chat experience, but I didn’t feel it improved much on the ChatGPT interface I was already using. Then I came across Hermes-Agent.

I liked that it was open source and could be customised. I already had access to Codex through ChatGPT, so I could use that as the main driver. But Hermes offered more than chat and projects: it gave me a way to bring together the assistant, my ongoing work and the things I wanted it to remember.

Like ChatGPT, Hermes lets me organise conversations into projects. I have projects for things such as Money, Health, Work and my server, so related conversations have a home. But one of the biggest differences for me is that Hermes can build up notes and skills from the work we do together. Those notes use Markdown, and the information can carry across conversations in a project.

That makes a real difference. If I’m working on my vlogging, I can return to that project and pick up with the background already there: what I’ve done, why I’m doing it, and how I’ve approached it.

A particularly useful example is my job search. I keep my CV, references, job descriptions and application materials together. When I find a new role, I can start a conversation with the job description. Hermes helps me assess how well I fit, points out where my experience matches the criteria and supports me through the application. If needed, it can help reshape my CV to bring the most relevant skills to the fore.

## From chatting to helping with the work

I’ve also been doing a lot with Docker, and I now have quite a few containers running on my server. Keeping an eye on all of that takes work. I have automatic updates and some recovery options, but in my science-fiction ideal, I wanted an assistant that could help look after the system too.

Hermes can run commands on my PC. I can ask it to investigate an issue, explain what it thinks needs doing and—where appropriate—ask before it makes changes. That makes the experience feel very different from simply asking a chatbot for advice.

One example was clearing out several redundant Docker services. The job involved more than stopping containers: it also meant removing related files and dependencies, and tidying the corresponding tiles on my monitoring website, Homepage. I asked Hermes to handle the work and investigate any further problems Homepage flagged. It identified what needed attention, checked with me before proceeding, and then carried out the agreed changes. That saved me a lot of effort—and, as we worked through it, Hermes also built up a better understanding of how my Docker setup was organised.

## An assistant that remembers—and shows up

Hermes can also run regular routines. Some are simple reminders; others are research tasks. For example, I have a Friday preview for my podcast, with specific instructions on what to research and how to present the findings. It arrives at about 3:05 pm on Fridays, ready for me to use in preparing the podcast.

I also have a daily routine that looks for jobs matching my CV and reports back at 9 am. Those are two examples of how I use scheduled tasks: to keep useful work moving without having to remember to start each search or research session myself.

This is getting closer to the assistant I’d imagined—not because it can do absolutely everything, but because it can remember context, help with practical tasks and run routines I’ve asked it to handle. It can also connect with systems such as Home Assistant and n8n, which opens up plenty of possibilities.

The future of AI and these newer agents is exciting. I’m glad I embraced the technology early, kept exploring what it could and couldn’t do, and learned how to use it thoughtfully. What began as experimenting with chatbots has become something much closer to the capable, connected assistant I’d pictured in science fiction.
