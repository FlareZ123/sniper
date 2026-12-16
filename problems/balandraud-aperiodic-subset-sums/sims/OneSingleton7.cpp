// A7: symmetrization of one singleton, with exact weak-half atom closure.
#define main whole_envelope_main
#include "WholeEnvelope7.cpp"
#undef main
int main(int argc,char**argv){ll lim=argc>1?atoll(argv[1]):2000000;ll rows=0,ns=0,closed=0,closedN=0,even=0,deficit=0,boundary=0,atoms=0,skip=0,hits=0,cuts=0,nodes=0,shapes=0;string line;
 while(getline(cin,line)){if(line.empty()||line[0]=='#')continue;istringstream in(line);int m,M,u,N;if(!(in>>m>>M>>u))return 2;vector<int>left;while(in>>N){++ns;Row r(m,M,u,N);
  if(u!=1||M<=2*N-F(m-1)){left.push_back(N);++skip;continue;}
  // The added negative singleton cannot make a proper periodic support:
  // by quotient saturation such a periodic support would be all G.
  if(r.s%2==0){++even;continue;}
  if(N!=F(m)-1){++deficit;continue;}
  // Equality is forced: W has exactly Q(s) subset sums and all
  // deletions are valid even-cardinality antisymmetric sets.
  int b=Q(r.s);assert(2*b<=M);int gap=r.gap();if(r.e>M/2||gap<=r.e+1){left.push_back(N);++skip;continue;}
  Row w=r;w.d=b;w.N=M-b;w.alpha=r.s-1;int D2=w.doubling();if(D2<2*r.e){++boundary;continue;}int mu=D2-2*r.e;
  if(mu>2||D2>M-2||gap<=D2-r.e||r.e>=M-(mu+4)*(mu+3)/2||!r.nofull()){left.push_back(N);++skip;continue;}
  ++atoms;Search search(r,D2,lim);search.baseExact=b;bool remain=search.run();auto z=search.st;hits+=z.hits;cuts+=z.cuts;nodes+=z.nodes;shapes+=z.shapes;if(remain)left.push_back(N);cerr<<"atom "<<m<<' '<<M<<' '<<N<<" gap="<<gap<<" D2="<<D2<<" shapes="<<z.shapes<<" nodes="<<z.nodes<<" hits="<<z.hits<<" cuts="<<z.cuts<<" closed="<<!remain<<'\n';
 }
 ++rows;if(left.empty())++closed;
 if(!left.empty()){cout<<m<<'\t'<<M<<'\t'<<u;for(int n:left)cout<<'\t'<<n;cout<<'\n';}}
 closedN=even+deficit+boundary+atoms-hits-cuts;
 cerr<<"SUMMARY rows="<<rows<<" N="<<ns<<" closed="<<closed<<" closedN="<<closedN<<" even="<<even<<" deficit="<<deficit<<" boundary="<<boundary<<" atoms="<<atoms<<" skip="<<skip<<" hits="<<hits<<" cuts="<<cuts<<" nodes="<<nodes<<" shapes="<<shapes<<'\n';}
