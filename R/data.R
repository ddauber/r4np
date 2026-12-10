# ------------------------------------------------------------------------------

#' World Values Survey \emph{(Extract)}
#'
#' A dataset which contains selected data from the World Values Survey for six
#' countries. This data was obtained in October 2020.
#'
#' @format A data frame with 8564 rows and 7 variables:
#' \describe{
#' \item{Participant ID}{\emph{Unique identifier for each participant}}
#' \item{Country name}{\emph{Country of the participant}}
#' \item{Gender}{\emph{Gender of participant | 0 = male, 1 = female}}
#' \item{Age}{\emph{Age of participant at the time of data collection}}
#' \item{relationship_status}{\emph{Relationship status of participant}}
#' \item{Freedom.of.Choice}{Item: \emph{Some people feel they have completely
#' free choice and control over their lives, while other people feel that
#' what they do has no real effect on what happens to them. Indicate how much
#' freedom of choice and control you feel you have over the way your life
#' turns out | 1 ("no choice at all") to 10 ("a great deal of choice").}}
#' \item{Satisfaction-with-life}{Item: \emph{All things considered, how satisfied
#' are you with your life as a whole these days? | 1 ("completely dissatisfied")
#' to 10 ("completely satisfied")}}
#' }
#'
#' The variable names are deliberately inconsistent (spaces, dots, hyphens and
#' capital letters) so that they can be used to practise cleaning column names.
#' Some variables contain missing values.
#'
#' @source World Values Survey (WVS) (\url{https://www.worldvaluessurvey.org})
"wvs"

# ------------------------------------------------------------------------------

#' World Values Survey \emph{(Extract, cleaned)}
#'
#' A cleaned version of the \code{\link{wvs}} dataset. Variable names follow a
#' consistent style, categorical variables are stored as factors, the
#' participant ID has been removed, and the dataset contains no missing values.
#'
#' @format A data frame with 8564 rows and 6 variables:
#' \describe{
#' \item{country}{\emph{Country of the participant}}
#' \item{gender}{\emph{Gender of participant ("female" or "male")}}
#' \item{age}{\emph{Age of participant at the time of data collection}}
#' \item{relationship_status}{\emph{Relationship status of participant}}
#' \item{freedom_of_choice}{Item: \emph{Some people feel they have completely
#' free choice and control over their lives, while other people feel that
#' what they do has no real effect on what happens to them. Indicate how much
#' freedom of choice and control you feel you have over the way your life
#' turns out | 1 ("no choice at all") to 10 ("a great deal of choice").}}
#' \item{satisfaction}{Item: \emph{All things considered, how satisfied
#' are you with your life as a whole these days? | 1 ("completely dissatisfied")
#' to 10 ("completely satisfied")}}
#' }
#' @source World Values Survey (WVS) (\url{https://www.worldvaluessurvey.org})
"wvs_nona"

# ------------------------------------------------------------------------------

#' Global Education Profiler \emph{(random sample)}
#'
#' A dataset containing information about students' \emph{social integration (si)}
#' experience at their Higher Education Institutions and their
#' \emph{communication skills (cs)} development. For \emph{cs}, scores for both
#' 'actual experience' (\code{_exp}) and 'importance to me' (\code{_imp}) are
#' available. This dataset only contains a random sample of 300 observations out
#' of well over 12,000 students as of August 2021.
#'
#' @format A data frame with 300 rows and 12 variables:
#' \describe{
#'   \item{age}{\emph{Age of participant}}
#'   \item{gender}{\emph{Gender of participant ("Female", "Male" or "Prefer not to say")}}
#'   \item{level_of_study}{\emph{Degree level at the time of the research project
#'   ("UG", "PGT", "PGR" or "Other")}}
#'   \item{si_socialise_with_people_exp}{\emph{Extent to which participants have opportunities to socialise with people from diverse cultural backgrounds}
#'   | 1 ("not at all") to 6 ("very much")}
#'   \item{si_supportive_friends_exp}{\emph{Extent to which participants have supportive friends with a diverse cultural background}
#'   | 1 ("not at all") to 6 ("very much")}
#'   \item{si_time_socialising_exp}{\emph{Extent to which participants take time to socialise with people from diverse cultural backgrounds}
#'   | 1 ("not at all") to 6 ("very much")}
#'   \item{cs_explain_ideas_imp}{\emph{Extent to which participants perceive improving in explaining ideas to others (importance)}
#'   | 1 ("not at all") to 6 ("very much")}
#'   \item{cs_find_clarification_imp}{\emph{Extent to which participants are able to clarify what others mean (importance)}
#'   | 1 ("not at all") to 6 ("very much")}
#'   \item{cs_learn_different_styles_imp}{\emph{Extent to which participants learn about other students' communication styles (importance)}
#'   | 1 ("not at all") to 6 ("very much")}
#'   \item{cs_explain_ideas_exp}{\emph{Extent to which participants perceive improving in explaining ideas to others (experience)}
#'   | 1 ("not at all") to 6 ("very much")}
#'   \item{cs_find_clarification_exp}{\emph{Extent to which participants are able to clarify what others mean (experience)}
#'   | 1 ("not at all") to 6 ("very much")}
#'   \item{cs_learn_different_styles_exp}{\emph{Extent to which participants learn about other students' communication styles (experience)}
#'   | 1 ("not at all") to 6 ("very much")}
#' }
#'
#' @source Global Education Profiler (\url{https://warwick.ac.uk/gep})
"gep"

# ------------------------------------------------------------------------------

#' Simpson's Paradox: A demonstration dataset \emph{(simulated)}
#'
#' A simulated dataset to demonstrate Simpson's Paradox: the relationship
#' between \code{performance} and \code{happiness} within each group points in
#' the opposite direction to the relationship across all groups combined.
#'
#' @format A data frame with 300 rows and 3 variables:
#' \describe{
#'   \item{performance}{\emph{Simulated change in performance}}
#'   \item{happiness}{\emph{Simulated change in happiness}}
#'   \item{group}{\emph{Group a participant belongs to ("Teacher", "Student" or "Parent")}}
#' }
#'
#' @source Dataset created with \code{correlation::simulate_simpson()}
"simpson"

# ------------------------------------------------------------------------------

#' COVID-19 data
#'
#' A dataset which contains daily COVID-19 cases and deaths, vaccination
#' information and public health and social measures (PHSM) for each country
#' covered by the World Health Organization (WHO). The data cover the period
#' from 3 January 2020 to 26 August 2021.
#'
#' @format A data frame with 142674 rows and 17 variables:
#' \describe{
#'   \item{date_reported}{Date when cases, deaths, PHSM, etc. were reported}
#'   \item{iso3}{Three-letter ISO 3166-1 country code}
#'   \item{country}{Name of country}
#'   \item{new_cases}{Number of new COVID-19 cases reported on that day. Negative
#'                    values reflect corrections to previously reported figures.}
#'   \item{cumulative_cases}{Total number of COVID-19 cases to date}
#'   \item{cumulative_deaths}{Total number of deaths due to COVID-19 to date}
#'   \item{fully_vaccinated}{Total number of fully vaccinated people (as of the
#'                           date of download)}
#'   \item{masks}{Severity index of mask measures in place}
#'   \item{travel}{Severity index of travel measures in place}
#'   \item{gatherings}{Severity index of measures limiting gatherings}
#'   \item{schools}{Severity index of school measures in place}
#'   \item{businesses}{Severity index of business measures in place}
#'   \item{movements}{Severity index of measures restricting movement}
#'   \item{global_index}{Global severity index of all measures in place. Higher
#'                       values on all severity indices indicate stricter measures.}
#'   \item{measures_in_place}{Lists all measures in place according to the WHO taxonomy}
#'   \item{region}{WHO region a country is located in}
#'   \item{population}{Population of a country in 2016 (WHO estimate)}
#' }
#'
#' @source World Health Organization (WHO). Data retrieved on 27 August 2021 from
#' \url{https://covid19.who.int/info/}. WHO data is licensed under the Creative
#' Commons Attribution 4.0 International License (CC BY 4.0).
"covid"

# ------------------------------------------------------------------------------

#' IC Training Data
#'
#' A dataset which contains real-world pre- and post-training test scores of 48
#' Intercultural Communication trainees. Participants' names were replaced with
#' random names.
#'
#' @format A data frame with 96 rows and 11 variables:
#' \describe{
#'   \item{name}{Random names created with the \code{randomNames} package}
#'   \item{test}{Defines whether a test was performed before ("pre_training")
#'               or after ("post_training") the training}
#'   \item{communication}{Level of confidence in communicating with people from
#'                        diverse cultural backgrounds. Mean of several items
#'                        | 1 (low) to 6 (high)}
#'   \item{teamwork}{Level of confidence in working with people from diverse
#'                   cultural backgrounds. Mean of several items
#'                   | 1 (low) to 6 (high)}
#'   \item{leadership}{Level of confidence in leading people from diverse
#'                     cultural backgrounds. Mean of several items
#'                     | 1 (low) to 6 (high)}
#'   \item{communication2}{'communication' as a factor with the levels "yes"
#'                         (score of 3.5 or higher) and "no"}
#'   \item{teamwork2}{'teamwork' as a factor with the levels "yes" (score of 3.5
#'                    or higher) and "no"}
#'   \item{leadership2}{'leadership' as a factor with the levels "yes" (score of
#'                      3.5 or higher) and "no"}
#'   \item{communication3}{'communication' as a factor with the levels "high"
#'                         (score of 5 or higher), "medium", and "low" (score of
#'                         2 or lower)}
#'   \item{teamwork3}{'teamwork' as a factor with the levels "high" (score of 5
#'                    or higher), "medium", and "low" (score of 2 or lower)}
#'   \item{leadership3}{'leadership' as a factor with the levels "high" (score
#'                      of 5 or higher), "medium", and "low" (score of 2 or lower)}
#' }
#'
#' @source Research conducted at the University of Warwick (2018)
"ic_training"

# ------------------------------------------------------------------------------

#' World Values Survey (Waves)
#'
#' A dataset excerpt from the World Values Survey including 3 countries
#' (Argentina, Japan and Mexico) over 7 waves of data collection. For each
#' country and wave, 100 respondents were randomly selected.
#'
#' @format A data frame with 2100 rows and 5 variables:
#' \describe{
#'   \item{id}{Identifier for each respondent within a country (1-100 for
#'             Argentina, 101-200 for Japan, 201-300 for Mexico). Each wave
#'             surveyed different people, so the same \code{id} in different
#'             waves does not refer to the same person.}
#'   \item{wave}{Wave of data collection ("w1" to "w7")}
#'   \item{country}{Three-letter country code ("ARG", "JPN" or "MEX")}
#'   \item{satisfaction}{Item: \emph{All things considered, how satisfied
#'         are you with your life as a whole these days? | 1 ("completely dissatisfied")
#'         to 10 ("completely satisfied")}}
#'   \item{freedom_of_choice}{Item: \emph{Some people feel they have completely
#'         free choice and control over their lives, while other people feel that
#'         what they do has no real effect on what happens to them. Indicate how much
#'         freedom of choice and control you feel you have over the way your life
#'         turns out | 1 ("no choice at all") to 10 ("a great deal of choice").}}
#' }
#'
#' @source World Values Survey (WVS). Data retrieved from \url{https://www.worldvaluessurvey.org}
"wvs_waves"

# ------------------------------------------------------------------------------

#' Halloween
#'
#' A dataset which contains data about Halloween consumer behaviour across the
#' US, the UK and Germany.
#'
#' @format A data frame with 5982 rows and 3 variables:
#' \describe{
#'   \item{expenses}{Expenses related to Halloween candies}
#'   \item{distance}{Distance covered while 'trick-or-treating'}
#'   \item{country}{Participant's country of residence ("GER", "UK" or "US")}
#' }
#'
#' @source Ripped from the dying hands of the Pumpkin Lord.
"halloween"

# ------------------------------------------------------------------------------

#' Start and end dates/times of a questionnaire
#'
#' A dataset which contains the start and end dates and times of participants
#' completing a questionnaire. Both are stored as text, so they can be used to
#' practise converting text into dates and times.
#'
#' @format A data frame with 84 rows and 3 variables:
#' \describe{
#'   \item{id}{Unique identifier of participant}
#'   \item{start}{The date and time at which a participant started the
#'                questionnaire, in the format "dd/mm/yyyy hh:mm"}
#'   \item{end}{The date and time at which a participant finished the
#'              questionnaire, in the format "dd/mm/yyyy hh:mm"}
#' }
#'
#' @source A random selection of observations from the Global Education Profiler (GEP).
"quest_time"

# ------------------------------------------------------------------------------

#' People and Nature Survey for England, 2020-2023
#'
#' The People and Nature Survey for England is a study conducted to gather
#' data on how people use, enjoy, and benefit from the natural environment in England.
#'
#' @format A data frame with 3585 rows and 19 variables:
#' \describe{
#'   \item{region}{Region in England where the participant lives.}
#'   \item{wave}{Wave of data collection (e.g. "Wave 2 - April 2020"). Data was
#'               collected in several waves, which allows analysing data over time.}
#'   \item{time_in_green}{Item: \emph{In the last 12 months, how often, on average have you spent free time
#'                        outside in green and natural spaces?}}
#'   \item{ncs_easy_walking_distance}{Item: \emph{How much do you agree or disagree with the following statements
#'                                    relating to green and natural spaces locally: Within easy walking distance.}
#'                    | 1 ("Strongly disagree") to 5 ("Strongly agree").}
#'   \item{ncs_relax_unwind}{Item: \emph{How much do you agree or disagree with the following statements relating
#'                           to green and natural spaces locally: Places where I can relax and unwind.}
#'                    | 1 ("Strongly disagree") to 5 ("Strongly agree").}
#'   \item{ncs_high_enough_standard}{Item: \emph{How much do you agree or disagree with the following statements
#'                                   relating to green and natural spaces locally: A high enough standard to want
#'                                   to spend time in.}
#'                    | 1 ("Strongly disagree") to 5 ("Strongly agree").}
#'   \item{imp_protect_environment}{Item: \emph{How important is protecting the environment to you personally?}
#'                    | 1 ("Not at all important") to 5 ("Very important").}
#'   \item{concerned_damaging_environment}{Item: \emph{How much do you agree or disagree with the following
#'                                         statement? I am concerned about damage to the natural environment.}
#'                    | 1 ("Strongly disagree") to 5 ("Strongly agree").}
#'   \item{pick_up_litter}{Item: \emph{How often do you do the actions below when you have the opportunity?
#'                         When I see litter, I pick it up.}
#'                    | 1 ("Never") to 5 ("Always / whenever I have the opportunity").}
#'   \item{vote_political_party}{Item: \emph{How often do you do the actions below when you have the opportunity?
#'                               I vote for political parties with strong environmental policies}
#'                    | 1 ("Never") to 5 ("Always / whenever I have the opportunity").}
#'   \item{change_lifestyle}{Item: \emph{Are you going to make changes to your lifestyle to protect the environment
#'                           (for example by recycling rather than throwing things away, using your car less and
#'                           buying local food)?}}
#'   \item{wb_lonely}{Item: \emph{How often do you feel lonely?}
#'                   | 1 ("Never") to 5 ("Often / always").}
#'   \item{wb_satisfied}{Item: \emph{Overall, how satisfied are you with your life nowadays?}
#'                   | 0 ("Not at all") to 10 ("Completely").}
#'   \item{wb_worthwhile}{Item: \emph{Overall, how worthwhile are the things you do in your life?}
#'                   | 0 ("Not at all") to 10 ("Completely").}
#'   \item{wb_happy}{Item: \emph{How happy were you feeling yesterday?}
#'                   | 0 ("Not at all") to 10 ("Completely").}
#'   \item{wb_worried_anxious}{Item: \emph{How anxious were you feeling yesterday?}
#'                   | 0 ("Not at all") to 10 ("Completely").}
#'   \item{wb_worried_anxious_r}{The reverse-scored version of \code{wb_worried_anxious},
#'                               i.e. \code{10 - wb_worried_anxious}.}
#'   \item{ncs}{Natural connectedness scale: the mean of the three \code{ncs_} items
#'              | 1 to 5. A higher score implies higher natural connectedness.}
#'   \item{wellbeing}{Wellbeing: the mean of \code{wb_satisfied}, \code{wb_worthwhile},
#'                    \code{wb_happy} and \code{wb_worried_anxious_r} | 0 to 10.
#'                    A higher score implies higher wellbeing.}
#' }
#'
#' @source Natural England. (2023). People and Nature Survey for England, 2020-2023: Open Access. 3rd Edition. UK Data Service. SN: 9092.
#'         \doi{10.5255/UKDA-SN-9092-3}
"pplnat"

# ------------------------------------------------------------------------------

#' European Quality of Life Survey Time Series, 2007 and 2011
#'
#' The EQLS dataset is a pan-European survey that captures both the objective
#' conditions of citizens' lives (e.g., employment, income, health) and their
#' subjective perceptions, including life satisfaction and happiness. Some items
#' were only asked in 2011, so they are missing for all participants in 2007.
#'
#' @format A data frame with 79270 rows and 44 variables:
#' \describe{
#'   \item{id}{Participant unique ID}
#'   \item{wave}{Wave of data collection ("2007" or "2011"). This allows comparing countries over time.}
#'   \item{country_name}{Name of the country the participant resides in.}
#'   \item{iso_code}{Two-letter country ISO code}
#'   \item{marital_status}{Marital status}
#'   \item{num_of_children}{Item: \emph{Number of children of your own}}
#'   \item{rural_urban_living}{Item: \emph{The area in which you live is...?}}
#'   \item{age_category}{Age group of respondent}
#'   \item{education}{Highest level of education completed}
#'   \item{gender}{Gender of participant}
#'   \item{employment}{Employment status}
#'   \item{trust_people}{Item: \emph{Would you say that most people can be trusted?}
#'                       | 1 ("You cannot be too careful") to 10 ("Most people can be trusted").}
#'   \item{freq_rel_service_use}{Item: \emph{How frequently do you: Attend religious services, apart from weddings, funerals or christenings?}
#'                               | 1 ("Every day or almost every day") to 5 ("Never").}
#'   \item{freq_internet_personal}{Item: \emph{How frequently do you: Use the Internet other than for work?}
#'                                 | 1 ("Every day or almost every day") to 5 ("Never").}
#'   \item{freq_sports}{Item: \emph{How frequently do you: Take part in sports or physical exercise?}
#'                      | 1 ("Every day or almost every day") to 5 ("Never").}
#'   \item{freq_social_activities}{Item: \emph{How frequently do you: Participate in social activities of a club, society, or an association?}
#'                                 | 1 ("Every day or almost every day") to 5 ("Never").}
#'   \item{vol_community_service}{Item: \emph{How often unpaid voluntary work in the last 12 months: Community and social services?}
#'                                | 1 ("Every week") to 4 ("Not at all").}
#'   \item{vol_education_cult_org}{Item: \emph{How often unpaid voluntary work in the last 12 months: Education, cultural, sports or professional organisation?}
#'                                 | 1 ("Every week") to 4 ("Not at all").}
#'   \item{vol_social_charities}{Item: \emph{How often unpaid voluntary work in the last 12 months: Social movements or charities?}
#'                               | 1 ("Every week") to 4 ("Not at all").}
#'   \item{vol_political_parties}{Item: \emph{How often unpaid voluntary work in the last 12 months: Political parties, trade unions?}
#'                                | 1 ("Every week") to 4 ("Not at all").}
#'   \item{vol_other_organisation}{Item: \emph{How often unpaid voluntary work in the last 12 months: Other voluntary organisations?}
#'                                 | 1 ("Every week") to 4 ("Not at all").}
#'   \item{volunteering_frequency}{Volunteering frequency, derived from the \code{vol_} items
#'                                 | 1 (no voluntary work in the last 12 months) to 3 (most frequent volunteering).}
#'   \item{sei_left_out_soc}{Item: \emph{I feel left out of society}
#'                           | 1 ("Strongly agree") to 5 ("Strongly disagree").}
#'   \item{sei_life_is_complicated}{Item: \emph{Life has become so complicated today that I almost can't find my way}
#'                                  | 1 ("Strongly agree") to 5 ("Strongly disagree").}
#'   \item{sei_not_recognised}{Item: \emph{I feel that the value of what I do is not recognised by others}
#'                             | 1 ("Strongly agree") to 5 ("Strongly disagree").}
#'   \item{sei_looked_down}{Item: \emph{Some people look down on me because of my job situation or income}
#'                          | 1 ("Strongly agree") to 5 ("Strongly disagree").}
#'   \item{sei_feel_close_to_people}{Item: \emph{I feel close to people in the area where I live}
#'                                   | 1 ("Strongly agree") to 5 ("Strongly disagree").}
#'   \item{sei}{Social Exclusion Index | 1 to 5. A higher score implies greater social exclusion.}
#'   \item{mwbi_felt_cheerful}{Item: \emph{Which is closest to how you have been feeling over the last 2 weeks? - I have felt cheerful and in good spirits}
#'                             | 1 ("All of the time") to 6 ("At no time").}
#'   \item{mwbi_felt_calm}{Item: \emph{Which is closest to how you have been feeling over the last 2 weeks? - I have felt calm and relaxed}
#'                         | 1 ("All of the time") to 6 ("At no time").}
#'   \item{mwbi_felt_active}{Item: \emph{Which is closest to how you have been feeling over the last 2 weeks? - I have felt active and vigorous}
#'                           | 1 ("All of the time") to 6 ("At no time").}
#'   \item{mwbi_felt_fresh}{Item: \emph{Which is closest to how you have been feeling over the last 2 weeks? - I woke up feeling fresh and rested}
#'                          | 1 ("All of the time") to 6 ("At no time").}
#'   \item{mwbi_life_is_interesting}{Item: \emph{Which is closest to how you have been feeling over the last 2 weeks? - My daily life has been filled with things that interest me}
#'                                   | 1 ("All of the time") to 6 ("At no time").}
#'   \item{mwbi_felt_tense}{Item: \emph{Which is closest to how you have been feeling over the last 2 weeks? - I have felt particularly tense}
#'                          | 1 ("All of the time") to 6 ("At no time").}
#'   \item{mwbi_felt_lonely}{Item: \emph{Which is closest to how you have been feeling over the last 2 weeks? - I have felt lonely}
#'                           | 1 ("All of the time") to 6 ("At no time").}
#'   \item{mwbi_felt_downhearted}{Item: \emph{Which is closest to how you have been feeling over the last 2 weeks? - I have felt downhearted and depressed}
#'                                | 1 ("All of the time") to 6 ("At no time").}
#'   \item{mwbi}{WHO-5 mental wellbeing index, based on the first five \code{mwbi_} items
#'               | 0 to 100. A higher score implies better mental wellbeing.}
#'   \item{wlbc_too_tired_household}{Item: \emph{I have come home from work too tired to do some of the household jobs which need to be done}
#'                                   | 1 ("Several times a week") to 5 ("Never").}
#'   \item{wlbc_fam_responsibilities}{Item: \emph{It has been difficult for me to fulfil my family responsibilities because of the amount of time I spend on the job}
#'                                    | 1 ("Several times a week") to 5 ("Never").}
#'   \item{wlbc_cannot_focus_on_work}{Item: \emph{I have found it difficult to concentrate at work because of my family responsibilities}
#'                                    | 1 ("Several times a week") to 5 ("Never").}
#'   \item{wlbc}{Work-life balance conflict, derived from the three \code{wlbc_} items
#'               | 1 (low conflict) to 3 (high conflict).}
#'   \item{hrs_work_first_job}{Item: \emph{How many hours do you normally work per week in your main job?}
#'                             Values of 80 or more hours are recorded as 80.}
#'   \item{hrs_work_additional_job}{Item: \emph{About how many hours per week did you work in this additional job?}
#'                                  Values of 60 or more hours are recorded as 60.}
#'   \item{work_hrs}{Total number of working hours per week, i.e. the sum of
#'                   \code{hrs_work_first_job} and \code{hrs_work_additional_job}.}
#' }
#'
#' @source European Foundation for the Improvement of Living and Working Conditions. (2015).
#'         European Quality of Life Time Series, 2007 and 2011: Open Access. UK Data Service.
#'         SN: 7724, \doi{10.5255/UKDA-SN-7724-1}.
"eqls"

# ------------------------------------------------------------------------------

#' European Quality of Life Survey Time Series (2011 only)
#'
#' The EQLS dataset is a pan-European survey that captures both the objective
#' conditions of citizens' lives (e.g., employment, income, health) and their
#' subjective perceptions, including life satisfaction and happiness. This
#' dataset is a subset of \code{\link{eqls}} and only contains data collected
#' in 2011.
#'
#' @format A data frame with 43636 rows and 44 variables:
#' \describe{
#'   \item{id}{Participant unique ID}
#'   \item{wave}{Wave of data collection. All observations are from 2011.}
#'   \item{country_name}{Name of the country the participant resides in.}
#'   \item{iso_code}{Two-letter country ISO code}
#'   \item{marital_status}{Marital status}
#'   \item{num_of_children}{Item: \emph{Number of children of your own}}
#'   \item{rural_urban_living}{Item: \emph{The area in which you live is...?}}
#'   \item{age_category}{Age group of respondent}
#'   \item{education}{Highest level of education completed}
#'   \item{gender}{Gender of participant}
#'   \item{employment}{Employment status}
#'   \item{trust_people}{Item: \emph{Would you say that most people can be trusted?}
#'                       | 1 ("You cannot be too careful") to 10 ("Most people can be trusted").}
#'   \item{freq_rel_service_use}{Item: \emph{How frequently do you: Attend religious services, apart from weddings, funerals or christenings?}
#'                               | 1 ("Every day or almost every day") to 5 ("Never").}
#'   \item{freq_internet_personal}{Item: \emph{How frequently do you: Use the Internet other than for work?}
#'                                 | 1 ("Every day or almost every day") to 5 ("Never").}
#'   \item{freq_sports}{Item: \emph{How frequently do you: Take part in sports or physical exercise?}
#'                      | 1 ("Every day or almost every day") to 5 ("Never").}
#'   \item{freq_social_activities}{Item: \emph{How frequently do you: Participate in social activities of a club, society, or an association?}
#'                                 | 1 ("Every day or almost every day") to 5 ("Never").}
#'   \item{vol_community_service}{Item: \emph{How often unpaid voluntary work in the last 12 months: Community and social services?}
#'                                | 1 ("Every week") to 4 ("Not at all").}
#'   \item{vol_education_cult_org}{Item: \emph{How often unpaid voluntary work in the last 12 months: Education, cultural, sports or professional organisation?}
#'                                 | 1 ("Every week") to 4 ("Not at all").}
#'   \item{vol_social_charities}{Item: \emph{How often unpaid voluntary work in the last 12 months: Social movements or charities?}
#'                               | 1 ("Every week") to 4 ("Not at all").}
#'   \item{vol_political_parties}{Item: \emph{How often unpaid voluntary work in the last 12 months: Political parties, trade unions?}
#'                                | 1 ("Every week") to 4 ("Not at all").}
#'   \item{vol_other_organisation}{Item: \emph{How often unpaid voluntary work in the last 12 months: Other voluntary organisations?}
#'                                 | 1 ("Every week") to 4 ("Not at all").}
#'   \item{volunteering_frequency}{Volunteering frequency, derived from the \code{vol_} items
#'                                 | 1 (no voluntary work in the last 12 months) to 3 (most frequent volunteering).}
#'   \item{sei_left_out_soc}{Item: \emph{I feel left out of society}
#'                           | 1 ("Strongly agree") to 5 ("Strongly disagree").}
#'   \item{sei_life_is_complicated}{Item: \emph{Life has become so complicated today that I almost can't find my way}
#'                                  | 1 ("Strongly agree") to 5 ("Strongly disagree").}
#'   \item{sei_not_recognised}{Item: \emph{I feel that the value of what I do is not recognised by others}
#'                             | 1 ("Strongly agree") to 5 ("Strongly disagree").}
#'   \item{sei_looked_down}{Item: \emph{Some people look down on me because of my job situation or income}
#'                          | 1 ("Strongly agree") to 5 ("Strongly disagree").}
#'   \item{sei_feel_close_to_people}{Item: \emph{I feel close to people in the area where I live}
#'                                   | 1 ("Strongly agree") to 5 ("Strongly disagree").}
#'   \item{sei}{Social Exclusion Index | 1 to 5. A higher score implies greater social exclusion.}
#'   \item{mwbi_felt_cheerful}{Item: \emph{Which is closest to how you have been feeling over the last 2 weeks? - I have felt cheerful and in good spirits}
#'                             | 1 ("All of the time") to 6 ("At no time").}
#'   \item{mwbi_felt_calm}{Item: \emph{Which is closest to how you have been feeling over the last 2 weeks? - I have felt calm and relaxed}
#'                         | 1 ("All of the time") to 6 ("At no time").}
#'   \item{mwbi_felt_active}{Item: \emph{Which is closest to how you have been feeling over the last 2 weeks? - I have felt active and vigorous}
#'                           | 1 ("All of the time") to 6 ("At no time").}
#'   \item{mwbi_felt_fresh}{Item: \emph{Which is closest to how you have been feeling over the last 2 weeks? - I woke up feeling fresh and rested}
#'                          | 1 ("All of the time") to 6 ("At no time").}
#'   \item{mwbi_life_is_interesting}{Item: \emph{Which is closest to how you have been feeling over the last 2 weeks? - My daily life has been filled with things that interest me}
#'                                   | 1 ("All of the time") to 6 ("At no time").}
#'   \item{mwbi_felt_tense}{Item: \emph{Which is closest to how you have been feeling over the last 2 weeks? - I have felt particularly tense}
#'                          | 1 ("All of the time") to 6 ("At no time").}
#'   \item{mwbi_felt_lonely}{Item: \emph{Which is closest to how you have been feeling over the last 2 weeks? - I have felt lonely}
#'                           | 1 ("All of the time") to 6 ("At no time").}
#'   \item{mwbi_felt_downhearted}{Item: \emph{Which is closest to how you have been feeling over the last 2 weeks? - I have felt downhearted and depressed}
#'                                | 1 ("All of the time") to 6 ("At no time").}
#'   \item{mwbi}{WHO-5 mental wellbeing index, based on the first five \code{mwbi_} items
#'               | 0 to 100. A higher score implies better mental wellbeing.}
#'   \item{wlbc_too_tired_household}{Item: \emph{I have come home from work too tired to do some of the household jobs which need to be done}
#'                                   | 1 ("Several times a week") to 5 ("Never").}
#'   \item{wlbc_fam_responsibilities}{Item: \emph{It has been difficult for me to fulfil my family responsibilities because of the amount of time I spend on the job}
#'                                    | 1 ("Several times a week") to 5 ("Never").}
#'   \item{wlbc_cannot_focus_on_work}{Item: \emph{I have found it difficult to concentrate at work because of my family responsibilities}
#'                                    | 1 ("Several times a week") to 5 ("Never").}
#'   \item{wlbc}{Work-life balance conflict, derived from the three \code{wlbc_} items
#'               | 1 (low conflict) to 3 (high conflict).}
#'   \item{hrs_work_first_job}{Item: \emph{How many hours do you normally work per week in your main job?}
#'                             Values of 80 or more hours are recorded as 80.}
#'   \item{hrs_work_additional_job}{Item: \emph{About how many hours per week did you work in this additional job?}
#'                                  Values of 60 or more hours are recorded as 60.}
#'   \item{work_hrs}{Total number of working hours per week, i.e. the sum of
#'                   \code{hrs_work_first_job} and \code{hrs_work_additional_job}.}
#' }
#'
#' @source European Foundation for the Improvement of Living and Working Conditions. (2015).
#'         European Quality of Life Time Series, 2007 and 2011: Open Access. UK Data Service.
#'         SN: 7724, \doi{10.5255/UKDA-SN-7724-1}.
"eqls_2011"

# ------------------------------------------------------------------------------

#' European Quality of Life Survey Time Series (2011 only, country aggregates)
#'
#' The EQLS dataset is a pan-European survey that captures both the objective
#' conditions of citizens' lives (e.g., employment, income, health) and their
#' subjective perceptions, including life satisfaction and happiness. This
#' dataset contains one row per country with the mean scores of selected
#' variables from \code{\link{eqls_2011}}.
#'
#' @format A data frame with 31 rows and 5 variables:
#' \describe{
#'   \item{country_name}{Name of the country.}
#'   \item{trust_people}{Mean of the item \emph{Would you say that most people can be trusted?}
#'                       | 1 ("You cannot be too careful") to 10 ("Most people can be trusted").}
#'   \item{sei}{Mean Social Exclusion Index | 1 to 5. A higher score implies greater social exclusion.}
#'   \item{mwbi}{Mean WHO-5 mental wellbeing index | 0 to 100. A higher score implies better mental wellbeing.}
#'   \item{wlbc}{Mean work-life balance conflict | 1 (low conflict) to 3 (high conflict).}
#' }
#'
#' @source European Foundation for the Improvement of Living and Working Conditions. (2015).
#'         European Quality of Life Time Series, 2007 and 2011: Open Access. UK Data Service.
#'         SN: 7724, \doi{10.5255/UKDA-SN-7724-1}.
"eqls_country_2011"

# ------------------------------------------------------------------------------

#' The Health Index for England (2015-2021)
#'
#' A selected range of variables from the Health Index for England dataset, which is
#' a comprehensive measure of national health, considering outcomes, behaviours, personal
#' circumstances, and environmental factors. It provides a single health score and allows
#' detailed breakdowns by location and topic, facilitating comparisons over time.
#'
#' @format A data frame with 2149 rows and 21 variables:
#' \describe{
#'   \item{area_name}{The area the data was collected from.}
#'   \item{region}{The region of England the area belongs to.}
#'   \item{year}{The year data was collected.}
#'   \item{activities_in_life_are_worthwhile}{The average score of respondents (16+) on how
#'                                            meaningful they find their life's activities.}
#'   \item{early_years_development}{The percentage of 5-year-olds meeting the expected early
#'                                  learning goals in personal, social, emotional, physical,
#'                                  communication, language, mathematics, and literacy at the
#'                                  end of the Early Years Foundation Stage (EYFS).}
#'   \item{feelings_of_anxiety}{The average anxiety score of respondents (16+) when asked
#'                              how they felt the day before.}
#'   \item{happiness}{The average happiness score of respondents (16+) when asked
#'                    how they felt the day before.}
#'   \item{healthy_eating}{The percentage of adults (16+) who report eating five or more
#'                         portions of fruit and vegetables on a 'usual day'.}
#'   \item{high_blood_pressure}{The percentage of people reporting high blood pressure
#'                              (hypertension), based on survey responses rather than GP records.}
#'   \item{household_overcrowding}{The percentage of households considered overcrowded, based
#'                                 on a standard calculation comparing the number of required
#'                                 rooms to the actual number of rooms.}
#'   \item{life_expectancy}{Period life expectancy at birth, i.e. the average number of years a
#'                          person born in a specific year and area would live if they experienced
#'                          that area's current age-specific mortality rates throughout their life.}
#'   \item{life_satisfaction}{The average life satisfaction score of respondents aged 16 and over.}
#'   \item{low_level_crime}{The number of police-recorded low-level crimes per 1,000 people, with
#'                          bicycle theft and shoplifting used as indicators of overall rates.}
#'   \item{mental_health_conditions}{The percentage of people reporting a mental health condition,
#'                                   such as depression or anxiety, based on survey responses
#'                                   rather than GP records.}
#'   \item{overweight_and_obesity_in_adults}{The percentage of adults (18+) who are overweight or
#'                                           obese, based on self-reported height and weight in a survey.}
#'   \item{overweight_and_obesity_in_children}{The percentage of children in Reception (aged 4-5)
#'                                             and Year 6 (aged 10-11) who are overweight or obese.}
#'   \item{physical_activity}{The percentage of adults (19+) reporting physical activity of 150 minutes
#'                            or more per week.}
#'   \item{rough_sleeping}{The number of people sleeping outdoors on a single night in October or November,
#'                         per 100,000 residents.}
#'   \item{smoking}{The percentage of adults (18+) who currently smoke cigarettes.}
#'   \item{unemployment}{The percentage of adults (16+) actively seeking work in the past four
#'                       weeks and available to start within two weeks, relative to the economically
#'                       active population.}
#'   \item{young_ppl_edu_empl_appren}{The percentage of 16 and 17-year-olds in sustained education,
#'                                    employment, or apprenticeships one year after key stage 4 (after
#'                                    school Year 11).}
#' }
#'
#' @source Office for National Statistics (ONS), released 16 June 2023, ONS website, Health Index Scores, England,
#' \url{https://www.ons.gov.uk/peoplepopulationandcommunity/healthandsocialcare/healthandwellbeing/datasets/healthindexscoresengland}.
"hie"

# ------------------------------------------------------------------------------

#' The Health Index for England (2021)
#'
#' A selected range of variables from the Health Index for England dataset, which is
#' a comprehensive measure of national health, considering outcomes, behaviours, personal
#' circumstances, and environmental factors. It provides a single health score and allows
#' detailed breakdowns by location and topic, facilitating comparisons over time. This
#' dataset is a subset of \code{\link{hie}} and only contains data collected in 2021.
#'
#' @format A data frame with 307 rows and 21 variables:
#' \describe{
#'   \item{area_name}{The area the data was collected from.}
#'   \item{region}{The region of England the area belongs to.}
#'   \item{year}{The year data was collected.}
#'   \item{activities_in_life_are_worthwhile}{The average score of respondents (16+) on how
#'                                            meaningful they find their life's activities.}
#'   \item{early_years_development}{The percentage of 5-year-olds meeting the expected early
#'                                  learning goals in personal, social, emotional, physical,
#'                                  communication, language, mathematics, and literacy at the
#'                                  end of the Early Years Foundation Stage (EYFS).}
#'   \item{feelings_of_anxiety}{The average anxiety score of respondents (16+) when asked
#'                              how they felt the day before.}
#'   \item{happiness}{The average happiness score of respondents (16+) when asked
#'                    how they felt the day before.}
#'   \item{healthy_eating}{The percentage of adults (16+) who report eating five or more
#'                         portions of fruit and vegetables on a 'usual day'.}
#'   \item{high_blood_pressure}{The percentage of people reporting high blood pressure
#'                              (hypertension), based on survey responses rather than GP records.}
#'   \item{household_overcrowding}{The percentage of households considered overcrowded, based
#'                                 on a standard calculation comparing the number of required
#'                                 rooms to the actual number of rooms.}
#'   \item{life_expectancy}{Period life expectancy at birth, i.e. the average number of years a
#'                          person born in a specific year and area would live if they experienced
#'                          that area's current age-specific mortality rates throughout their life.}
#'   \item{life_satisfaction}{The average life satisfaction score of respondents aged 16 and over.}
#'   \item{low_level_crime}{The number of police-recorded low-level crimes per 1,000 people, with
#'                          bicycle theft and shoplifting used as indicators of overall rates.}
#'   \item{mental_health_conditions}{The percentage of people reporting a mental health condition,
#'                                   such as depression or anxiety, based on survey responses
#'                                   rather than GP records.}
#'   \item{overweight_and_obesity_in_adults}{The percentage of adults (18+) who are overweight or
#'                                           obese, based on self-reported height and weight in a survey.}
#'   \item{overweight_and_obesity_in_children}{The percentage of children in Reception (aged 4-5)
#'                                             and Year 6 (aged 10-11) who are overweight or obese.}
#'   \item{physical_activity}{The percentage of adults (19+) reporting physical activity of 150 minutes
#'                            or more per week.}
#'   \item{rough_sleeping}{The number of people sleeping outdoors on a single night in October or November,
#'                         per 100,000 residents.}
#'   \item{smoking}{The percentage of adults (18+) who currently smoke cigarettes.}
#'   \item{unemployment}{The percentage of adults (16+) actively seeking work in the past four
#'                       weeks and available to start within two weeks, relative to the economically
#'                       active population.}
#'   \item{young_ppl_edu_empl_appren}{The percentage of 16 and 17-year-olds in sustained education,
#'                                    employment, or apprenticeships one year after key stage 4 (after
#'                                    school Year 11).}
#' }
#'
#' @source Office for National Statistics (ONS), released 16 June 2023, ONS website, Health Index Scores, England,
#' \url{https://www.ons.gov.uk/peoplepopulationandcommunity/healthandsocialcare/healthandwellbeing/datasets/healthindexscoresengland}.
"hie_2021"

# ------------------------------------------------------------------------------

#' Alcohol consumption around the world (2000-2019)
#'
#' A dataset which contains information about alcohol consumption across
#' various countries in 2000, 2005, 2010, 2015 and 2019.
#'
#' @format A data frame with 936 rows and 4 variables:
#' \describe{
#'   \item{country}{Name of the country}
#'   \item{code}{Three-letter ISO 3166-1 country code}
#'   \item{year}{The year the data refers to}
#'   \item{consumption}{Total alcohol consumption per capita, i.e. litres of
#'                      pure alcohol consumed per person aged 15 or older in
#'                      that year.}
#' }
#'
#' @source Multiple sources compiled by World Bank (2024), processed by Our World in Data.
#' "Total alcohol consumption per capita - In liters of pure alcohol, projected estimates,
#' 15+ years of age", \url{https://ourworldindata.org/alcohol-consumption}. World Health Organization (via World Bank),
#' "World Development Indicators", \url{https://datacatalog.worldbank.org/search/dataset/0037712/World-Development-Indicators}.
"alcohol"

# ------------------------------------------------------------------------------

#' Alcohol consumption around the world (2019)
#'
#' A dataset which contains information about alcohol consumption across
#' various countries in 2019. This dataset is a subset of \code{\link{alcohol}}.
#'
#' @format A data frame with 188 rows and 4 variables:
#' \describe{
#'   \item{country}{Name of the country}
#'   \item{code}{Three-letter ISO 3166-1 country code}
#'   \item{year}{The year the data refers to}
#'   \item{consumption}{Total alcohol consumption per capita, i.e. litres of
#'                      pure alcohol consumed per person aged 15 or older in
#'                      that year.}
#' }
#'
#' @source Multiple sources compiled by World Bank (2024), processed by Our World in Data.
#' "Total alcohol consumption per capita - In liters of pure alcohol, projected estimates,
#' 15+ years of age", \url{https://ourworldindata.org/alcohol-consumption}. World Health Organization (via World Bank),
#' "World Development Indicators", \url{https://datacatalog.worldbank.org/search/dataset/0037712/World-Development-Indicators}.
"alcohol_2019"

# ------------------------------------------------------------------------------

#' The Health Index for England (2015 and 2021)
#'
#' A selected range of variables from the Health Index for England dataset, which is
#' a comprehensive measure of national health, considering outcomes, behaviours, personal
#' circumstances, and environmental factors. It provides a single health score and allows
#' detailed breakdowns by location and topic, facilitating comparisons over time. This
#' dataset only contains data collected in 2015 and 2021.
#'
#' @format A data frame with 614 rows and 6 variables:
#' \describe{
#'   \item{area_name}{The area the data was collected from.}
#'   \item{year}{The year data was collected (2015 or 2021).}
#'   \item{feelings_of_anxiety}{The average anxiety score of respondents (16+) when asked
#'                              how they felt the day before.}
#'   \item{happiness}{The average happiness score of respondents (16+) when asked
#'                    how they felt the day before.}
#'   \item{healthy_eating}{The percentage of adults (16+) who report eating five or more
#'                         portions of fruit and vegetables on a 'usual day'.}
#'   \item{life_satisfaction}{The average life satisfaction score of respondents aged 16 and over.}
#' }
#'
#' @source Office for National Statistics (ONS), released 16 June 2023, ONS website, Health Index Scores, England,
#' \url{https://www.ons.gov.uk/peoplepopulationandcommunity/healthandsocialcare/healthandwellbeing/datasets/healthindexscoresengland}.
"hie_15_21"

# ------------------------------------------------------------------------------

#' Student Life (Open comments)
#'
#' This dataset contains English comments by students about their study
#' experiences at a fictitious university.
#'
#' @format A data frame with 209 rows and 2 variables:
#' \describe{
#'   \item{comment}{Comments by students about their study experiences.}
#'   \item{social_inclusion}{Level of social inclusion experienced by the student
#'                           | 1 ("I feel lonely") to 10 ("I feel part of the campus community").}
#' }
#'
#' @source Fictitious dataset created for educational purposes.
"comments"

# ------------------------------------------------------------------------------

#' Student Reading Time
#'
#' This dataset contains the weekly reading time of students at different
#' degree levels at a fictitious university.
#'
#' @format A data frame with 1000 rows and 3 variables:
#' \describe{
#'   \item{gender}{Gender of the participant ("female", "male" or "non-binary")}
#'   \item{degree_level}{Degree level of the participant ("UG", "PGT" or "PGR")}
#'   \item{min_reading}{Reading time per week measured in minutes}
#' }
#'
#' @source Fictitious dataset created for educational purposes.
"reading_time"

# ------------------------------------------------------------------------------

#' Salary, Work experience, and Mindfulness (SWM)
#'
#' This dataset contains information about employees' salary, their working
#' experience and the time they spent on mindfulness practices.
#'
#' @format A data frame with 100 rows and 3 variables:
#' \describe{
#'   \item{salary}{Salary earned (in USD 1000)}
#'   \item{work_experience}{Years of working experience}
#'   \item{mindfulness}{Minutes spent on mindfulness practices in a 5-day working week.}
#' }
#'
#' @source Fictitious dataset created for educational purposes.
"swm"
