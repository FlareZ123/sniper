// A32 exact adjacent-mark separator for the C4 mark graph.
#include "forced_hall32_bounds.hpp"
#include <fstream>
struct PairBase:ExtendedBase{
 using ExtendedBase::ExtendedBase;
 struct Mark{int A,U;ll score;};
 vector<pair<int,int>> width2;
 int isolated=0;
 void prepare(){residue();int full=0;for(int v:d)full|=v;isolated=((1<<r)-1)^full;for(int S=0;S<n;S++)if(pc(dn[S])==sz[S]){int qr=(n-1)^S,kr=dn[S];int rows=0,cols=0;for(int R=qr;R;R&=R-1){int e=d[bit(R)]&kr;if(e){rows|=R&-R;cols|=e;}}if(pc(rows)>1&&pc(cols)>1)width2.push_back({qr,kr});}}
 int service2(int A,int U)const{int count=0;for(auto [qr,kr]:width2){int x=qr&~A,y=kr&~U,def=pc(x)+pc(y);if(def>2)continue;if(!def){count++;continue;}int rows=0,cols=0;for(int R=qr&~x;R;R&=R-1){int e=d[bit(R)]&kr&~y;if(e){rows|=R&-R;cols|=e;}}if(def==2?rows==0:(pc(rows)<=1||pc(cols)<=1))count++;}return count;}
 // In the C4 mark graph each vertex occurs in exactly two mark edges. Thus
 // 2*target = sum_edges(W1(a)+W1(b)+2W2(a intersect b)).
 // Nonnegative lambda charges missing isolated K columns (conditional no universal),
 // and mu rewards pair service of every width-2 tight cover (unconditional).
 ll pair_gap(V L,ll lambda=0,ll mu=0)const{
  const ll BAD=numeric_limits<ll>::min()/8;ll scalar[3][16][16];for(int t=1;t<=2;t++)for(int s=0;s<=q;s++)for(int k=0;k<=r;k++)scalar[t][s][k]=dot(L,T[s+t][k]);
  vector<int> R=reps();vector<int> rid(1<<r,-1);for(int i=0;i<int(R.size());i++)rid[R[i]]=i;
  vector<ll> table(R.size()*n,BAD);vector<ll> max2(n,BAD);ll global2=BAD;vector<Mark> marks;ll g1[256],g2[256];int ms[256];
  for(int j=0;j<int(R.size());j++){int U=R[j];if(pc(U)>r-1)continue;for(int S=0;S<n;S++){int k=pc(U&~dn[S]);ms[S]=sz[S]+k;g1[S]=scalar[1][sz[S]][k];g2[S]=scalar[2][sz[S]][k];}for(int b=1;b<n;b<<=1)for(int a=0;a<n;a+=2*b)for(int s=a;s<a+b;s++){ms[s+b]=max(ms[s+b],ms[s]);g1[s+b]+=g1[s];g2[s+b]+=g2[s];}for(int A=0;A<n;A++){if(ms[A]+1<=r&&sz[A]+1<=q)marks.push_back({A,U,g1[A]+lambda*pc(isolated&~U)});if(ms[A]+2<=r&&sz[A]+2<=q){ll v=2*g2[A]+mu*service2(A,U);table[j*n+A]=v;max2[A]=max(max2[A],v);global2=max(global2,v);}}}
  // Every possible relative overlap in each twin class is allowed. The score for
  // a fixed common count vector is exact and independent of within-class labels.
  map<int,int> gr;for(int j=0;j<r;j++){int m=0;for(int i=0;i<q;i++)if(d[i]>>j&1)m|=1<<i;gr[m]|=1<<j;}vector<vector<int>> mult;vector<int> gm;int multiMask=0;for(auto [m,G]:gr)if(pc(G)>1){vector<int> pref{0};for(int V=G;V;V&=V-1)pref.push_back(pref.back()|(V&-V));mult.push_back(pref);gm.push_back(G);multiMask|=G;}
  sort(marks.begin(),marks.end(),[](auto a,auto b){return a.score>b.score;});assert(!marks.empty()&&global2!=BAD);
  ll goal=2*dot(L,target)+2*lambda*pc(isolated)+mu*(ll)width2.size(),best=BAD;
  for(int i=0;i<int(marks.size());i++){const auto&a=marks[i];if(a.score+marks[0].score+global2<=best)break;for(int j=i;j<int(marks.size());j++){const auto&b=marks[j];ll sum=a.score+b.score;if(sum+global2<=best)break;int A=a.A&b.A;if(max2[A]==BAD||sum+max2[A]<=best)continue;
   int fixed=(a.U&b.U)&~multiMask;int lo[12],hi[12];for(int g=0;g<int(gm.size());g++){int ca=pc(a.U&gm[g]),cb=pc(b.U&gm[g]);lo[g]=max(0,ca+cb-pc(gm[g]));hi[g]=min(ca,cb);}bool open=false;
   auto rec=[&](auto&&self,int g,int U)->void{if(open)return;if(g==int(gm.size())){int id=rid[U];assert(id>=0);ll v=table[id*n+A];if(v!=BAD){best=max(best,sum+v);if((__int128)4*best>=goal)open=true;}return;}for(int c=lo[g];c<=hi[g]&&!open;c++)self(self,g+1,U|mult[g][c]);};rec(rec,0,fixed);if(open)return 0;
  }}assert(best!=BAD);return goal-4*best;
 }
 pair<int,ll> solve(){prepare();V L=direction(target,(sqrt(5.)-1)/2),L2=direction(target,(sqrt(5.)+1)/2);ll g=pair_gap(L);if(g>0)return {1,g};g=pair_gap(L2);if(g>0)return {2,g};for(int a=-2;a<=2;a++)if(a){V D{};for(int i=0;i<4;i++)D[i]=2*L[i]+a*L2[i];g=pair_gap(D);if(g>0)return {3,g};}
  if(!width2.empty())for(ll w:{10000LL,100000LL,1000000LL,10000000LL,100000000LL}){g=pair_gap(L,0,w);if(g>0)return {4,g};}
  if(isolated)for(ll w:{10000LL,100000LL,1000000LL,10000000LL,100000000LL}){g=pair_gap(L,w,0);if(g>0)return {5,g};}
  return {0,0};
 }
};
int main(int argc,char**argv){assert(argc>=2);init();ifstream in(argv[1]);string s;array<uint64_t,6> counts{};ll minGap=numeric_limits<ll>::max();while(getline(in,s)){if(s.rfind("OPEN ",0)!=0)continue;auto p=s.find(" D ");assert(p!=string::npos);Rows D;string tail=s.substr(p+3);size_t start=0;while(start<tail.size()){size_t end=tail.find(' ',start);D.push_back(stoi(tail.substr(start,end-start)));if(end==string::npos)break;start=end+1;}assert(D.size()==7);PairBase B(D,12);auto [typ,gap]=B.solve();counts[typ]++;if(typ)minGap=min(minGap,gap);else cout<<s<<endl;uint64_t total=0;for(auto x:counts)total+=x;if(total%20==0){cout<<"PROGRESS "<<total<<" counts";for(auto c:counts)cout<<" "<<c;cout<<" min="<<minGap<<endl;}}
 cout<<"DONE counts";for(auto c:counts)cout<<" "<<c;cout<<" min="<<minGap<<endl;
}
