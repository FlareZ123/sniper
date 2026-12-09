#define main quotient_main
#include "rank6-quotient-attachment-agent60.cpp"
#undef main
#include <set>
#include <numeric>
#include <sstream>
struct Lift{int core,mark;vector<int>g;};
vector<Core> qs,roots;vector<vector<Lift>> maps;
L liftchecks=0,invalid=0,lnodes=0,lrank=0,lfail=0;int ldepth=0,lower=10;
vector<Core> readcores(istream&in,int n){vector<Core>cs;for(int i=0;i<n;i++){Core C;int A,R,B,u;in>>C.id>>C.p>>A>>R>>B;for(int j=0;j<C.p;j++)in>>u;C.aut.resize(A,vector<int>(C.p));for(auto&a:C.aut)for(int&x:a)in>>x;C.terms.resize(R);for(auto&t:C.terms)in>>t.mask>>t.k>>t.c;C.words.resize(B);for(int&x:C.words)in>>x;assert(C.id==i);cs.push_back(C);}return cs;}
bool direct(const L*h,int d,int ix,M x,M y,int dep){++lnodes;ldepth=max(ldepth,dep);const Node&N=tree[ix];int lmax=min(22,51-d);assert(lmax>=7);L C=N.C[lmax];if(C<=0){++lrank;return true;}I del=y.hi-x.lo,S=4*I(max(x.E,y.E))+del*del;I den=Q-N.a;if((S+C-I(U)*d)*den*den<I(U)*Q*Q)return true;if(N.l<0)return false;M m=moment(h,d,tree[N.l].b);return direct(h,d,N.l,x,m,dep+1)&&direct(h,d,N.r,m,y,dep+1);}
bool canonical_mark(const Core&C,int mark,const vector<int>&l){for(auto&a:C.aut){if(a[mark]!=mark)continue;for(int i=0;i<C.p;i++){if(l[i]<l[a[i]])break;if(l[i]>l[a[i]])return false;}}return true;}
void eval(const Core&C,int mark,const vector<int>&l,int M){if(!canonical_mark(C,mark,l))return;for(int x:C.words){if(__builtin_popcount(unsigned(x))>=3)continue;int s=0;while(x){int j=__builtin_ctz(unsigned(x));s+=l[j];x&=x-1;}if(s<3){++invalid;return;}}
 ++liftchecks;int d=M-5;L h[56]={};int S[4096];S[0]=0;for(int x=1;x<(1<<C.p);x++)S[x]=S[x&(x-1)]+l[__builtin_ctz(unsigned(x))];for(auto t:C.terms){int j=S[t.mask]-t.k;assert(j>=0&&j<=M);h[j]+=t.c;}
 for(int i=0;i<5;i++)for(int j=1;j<=M;j++)h[j]+=h[j-1];assert(h[0]==1);L mass=0;for(int j=0;j<=M;j++){assert(h[j]>=0);if(j>=d)assert(h[j]==0);mass+=h[j];}assert(mass<=L(M)*(M-1)*(M-2)*(M-3)*(M-4)/120);
 if(!direct(h,d,0,moment(h,d,0),moment(h,d,ZMAX),0)){++lfail;cerr<<"LIFT FAIL "<<C.id<<" mark "<<mark<<" M "<<M<<":";for(int x:l)cerr<<' '<<x;cerr<<'\n';}}
void splits(const Core&C,const Lift&g,const vector<vector<int>>&fib,const vector<int>&v,int a,int q,int M,vector<int>&l){if(q==(int)v.size()){eval(C,g.mark,l,M);return;}auto& f=fib[q];assert(f.size()==1||f.size()==2);if(f.size()==1){if(v[q]<=a){l[f[0]]=v[q];splits(C,g,fib,v,a,q+1,M,l);}return;}for(int x=max(1,v[q]-a);x<=min(a,v[q]-1);x++){l[f[0]]=x;l[f[1]]=v[q]-x;splits(C,g,fib,v,a,q+1,M,l);}}
void replay(int qid,const vector<int>&v){const auto&Qcore=qs[qid];int M=accumulate(v.begin(),v.end(),0);set<vector<int>> orbit;for(auto&a:Qcore.aut){vector<int>w(v.size());for(int j=0;j<Qcore.p;j++)w[a[j]]=v[j];orbit.insert(w);}for(auto&g:maps[qid]){const auto&C=roots[g.core];vector<vector<int>> fib(v.size());for(int j=0;j<C.p;j++)if(j!=g.mark){assert(g.g[j]>=0&&g.g[j]<Qcore.p);fib[g.g[j]].push_back(j);}vector<int>l(C.p);for(int a=lower;a<=min(22,49-M);a++){l[g.mark]=a;for(auto&w:orbit)splits(C,g,fib,w,a,0,M+a,l);}}}
int main(int argc,char**argv){assert(argc==4);lower=stoi(argv[3]);for(int z=0;z<=Q;z++){plo[z][0]=phi[z][0]=W;for(int j=1;j<=D;j++){plo[z][j]=plo[z][j-1]*z/Q;phi[z][j]=(phi[z][j-1]*z+Q-1)/Q;}}L h[50];fill(h,h+50,1);for(int ell=7;ell<=22;ell++)for(int z=0;z<=ZMAX;z++)cm[ell][z]=moment(h,ell-2,z);build(0,ZMAX);
 ifstream in(argv[1]);int r,n;in>>r>>n;assert(r==4&&n==16);qs=readcores(in,n);ifstream fin(argv[2]);fin>>n;assert(n==67);roots=readcores(fin,n);fin>>n;assert(n==16);maps.resize(n);for(int i=0;i<n;i++){int j,k;fin>>j>>k;assert(i==j);for(int p=0;p<k;p++){Lift g;fin>>g.core>>g.mark;g.g.resize(roots[g.core].p);for(int&x:g.g)fin>>x;assert(g.g[g.mark]==-1);maps[i].push_back(g);}}
 string line;set<pair<int,vector<int>>> seen;L count=0;while(getline(cin,line)){if(line.rfind("FAIL ",0)!=0)continue;istringstream ss(line);string f,m;int id;ss>>f>>id>>m;assert(id>=0&&id<16);vector<int>v(qs[id].p);for(int&x:v){ss>>x;assert(x>0);}assert(m=="M="+to_string(accumulate(v.begin(),v.end(),0))+":");assert(seen.insert({id,v}).second);L before=liftchecks,bad=lfail;replay(id,v);++count;cout<<"REPLAY "<<id<<' '<<m;for(int x:v)cout<<' '<<x;cout<<" checks "<<liftchecks-before<<" failed "<<lfail-bad<<'\n';}
 cout<<"TOTAL exceptions "<<count<<" liftchecks "<<liftchecks<<" invalid "<<invalid<<" failed "<<lfail<<" nodes "<<lnodes<<" rank "<<lrank<<" depth "<<ldepth<<endl;return lfail!=0;}
