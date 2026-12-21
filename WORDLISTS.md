# Word lists

The English and Spanish banks are the small hand-curated lists mintype has
always used. The French, German, Portuguese and Italian banks are adapted
from the 2018 FrequencyWords lists by Hermit Dave:

<https://github.com/hermitdave/FrequencyWords>

FrequencyWords content is licensed under CC BY-SA 4.0:
<https://creativecommons.org/licenses/by-sa/4.0/>. The adapted banks in
`mintype/languages.kes` remain under that license. They take the first 300
entries of each language's `*_50k.txt` file after lowercasing, removing
one-character entries, rejecting tokens whose apostrophe-separated parts are
not alphabetic, and removing duplicates.

The French, German, Portuguese and Italian quotes are short public-domain
excerpts or traditional proverbs, attributed beside each quote.

mintype can also load a local plain-text word list from Settings → General.
Whitespace separates words; lines whose first non-space character is `#` are
comments. Selecting the `word list` language uses that file for word tests.
