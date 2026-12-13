#include <memory>
#include "ActualDP125Core80.hpp"
#include <sstream>
int main(int argc,char**argv){assert(argc==3||argc==4);int lo=atoi(argv[1]),hi=atoi(argv[2]);initparts(hi);ifstream in(argc==4?argv[3]:"residual-24-30.tsv");assert(in);ofstream out("actual80-"+to_string(lo)+"-"+to_string(hi)+".tsv");string line;int pm=-1,pM=-1;unique_ptr<Row> r;unique_ptr<SpanDP> dp;unique_ptr<ActualDP> a;int total=0,surv=0;while(getline(in,line)){istringstream s(line);int m,M,u,n;vector<int>N;s>>m>>M>>u;while(s>>n)N.push_back(n);if(m<lo||m>hi)continue;total++;if(m!=pm||M!=pM){pm=m;pM=M;a.reset();dp.reset();r=make_unique<Row>(m,M);dp=make_unique<SpanDP>(*r,m-1);dp->compute();a=make_unique<ActualDP>(*dp);a->compute();}auto &t=a->at((m-u)/2,u,dp->nd-1);auto it=lower_bound(N.begin(),N.end(),t.L);if(it!=N.end()){surv++;out<<m<<'\t'<<M<<'\t'<<u;while(it!=N.end())out<<'\t'<<*it++;out<<'\n';}}
cout<<total<<' '<<surv<<'\n';}
