\name{AAStringSet}
\alias{AAStringSet}

\title{Do Not Read; This is a Hack}
\description{
  Hack to work around a dependency that uses "Depends" instead of properly
  using "Imports".
}
\usage{
AAStringSet(x = character(), start = NA, end = NA, width = NA,
            use.names = TRUE)
}
\arguments{
  \item{x}{Irrelevant}
  \item{start}{Irrelevant}
  \item{end}{Irrelevant}
  \item{width}{Irrelevant}
  \item{use.names}{Irrelevant}
}
\details{
  The \code{SVAlignR} package uses the \code{msa} package from
  BioConductor to align strings that we can pretend are amino
  acids. This causes the \code{msa} function to invoke the
  \code{AAStringSet} function from the \code{Biostrings}
  package. However, the \code{msa DESCRIPTION} file includes the
  statement "\code{Depends; Biostrings}", while its \code{NAMESPACE}
  file includes ther line
  "\code{importFrom(Biostrings, BStringSet, writeXStringSet)}". As a
  result, if my pacakge only (properly) "Imports" msa, then it will fail
  with an error saying "cannot locate function AAStringSet". So, this
  package now re-exports the function from Biostrings so that it is on
  the search path and \code{msa} can find it.
}
\value{
  Irrelevant.
}
\author{Kevin R. Coombes <krc@silicovore.com>}
\seealso{
  For the real manpage, look at \code{\link[Biostrings]{AAStringSet}}
}
\examples{
AAStringSet
}
\keyword{models}
