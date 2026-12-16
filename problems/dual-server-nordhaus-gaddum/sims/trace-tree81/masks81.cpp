// Reproduce a single CEGAR witness batch from its saved projected graph.
// This does not use a SAT solver. Rebuild_tree81.py separately checks the
// returned witness syntax and constructs the necessary failure clauses.
#include <bits/stdc++.h>
using namespace std; using U=uint32_t;
struct W{U S,R,A;};
int main(int argc,char**argv){if(argc!=4)return 2;int d=atoi(argv[1]),N=17-d,c=9-d,cap=atoi(argv[2]);ifstream in(argv[3]);U e[16]={},t[16]={};for(int u=0;u<N;u++)if(!(in>>e[u]>>t[u]))return 3;string extra;if(in>>extra)return 4;
 vector<W> all;U full=(1u<<N)-1,tfull=(1u<<d)-1;for(U S=0;S<=full;S++)if(__builtin_popcount(S)==c){for(U R=S;;R=(R-1)&S){for(U A=1;A<(1u<<(d-1));A++)all.push_back({S,R,A});if(!R)break;}}
 mt19937 gen(20261213);shuffle(all.begin(),all.end(),gen);int count=0;
 for(auto w:all){bool ok=true;U white=full^w.S;while(white){int u=__builtin_ctz(white);white&=white-1;if(!((e[u]&w.R)||(t[u]&w.A))||!((e[u]&(w.S^w.R))||(t[u]&(tfull^w.A)))){ok=false;break;}}if(ok){cout<<w.S<<' '<<w.R<<' '<<w.A<<'\n';if(++count==cap)break;}}
 return count==cap?0:5;
}
