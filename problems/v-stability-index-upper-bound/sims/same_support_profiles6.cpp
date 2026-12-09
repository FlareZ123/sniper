// Exact all-power socle defects for two genuine mixed monomials of identical support.
// Independent implementation: enumerate residue rows, corrected hit envelopes,
// and finite blocker boxes. No extrapolation from a finite power scan.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using V=vector<int>; using P=pair<int,int>;
struct HState { int s,t,l; V z; };
struct Counts { uint64_t pairs=0,dependent=0,residues=0,eligible=0,env=0,rays=0,finite=0,lateFull=0,lateMin=0; int maxDefectThreshold=0,maxMinThreshold=0,maxExcess=-999, maxFullExcess=-999; };
bool le(const V&a,const V&b){for(size_t i=0;i<a.size();++i) if(a[i]>b[i])return false; return true;}
V vmax(V a,const V&b){for(size_t i=0;i<a.size();++i)a[i]=max(a[i],b[i]);return a;}
int sum(const V&a){return accumulate(a.begin(),a.end(),0);}
void insert_min(vector<V>&a,V b){for(auto&c:a)if(le(c,b))return;a.erase(remove_if(a.begin(),a.end(),[&](const V&c){return le(b,c);}),a.end());a.push_back(move(b));}
bool blocked(const V&q,const vector<V>&B){for(auto&b:B)if(le(b,q))return true;return false;}
// All counts less than their individual residue periods. A reduction is
// precisely a shorter equal-residue coordinatewise smaller mixed product.
vector<HState> irreducible(int d,const vector<P>&p,int L1,int L2){vector<HState> H;map<V,vector<HState>> groups;int n=p.size();for(int l=0;l<=L1+L2-2;++l)for(int s=max(0,l-L2+1);s<L1&&s<=l;++s){int t=l-s;V z(n),r(n);for(int i=0;i<n;++i){z[i]=s*p[i].first+t*p[i].second;r[i]=z[i]%d;}bool red=false;auto&g=groups[r];for(auto&h:g)if(h.l<l&&le(h.z,z)){red=true;break;}if(!red){HState h{s,t,l,z};g.push_back(h);H.push_back(move(h));}}return H;}
struct Solver {
 int d,n,R=0,A=0,B=0,Kmax=0,emax;vector<P> p;vector<HState> H;V r;vector<V> cap;V gain,hit;vector<vector<vector<int>>> hitIdx;vector<vector<int>> delta;vector<set<int>> profiles;Counts& stats;
 Solver(int d_,vector<P> p_,vector<HState> H_,Counts& st):d(d_),n(p_.size()),p(move(p_)),H(move(H_)),r(n),cap(H.size(),V(n)),gain(H.size()),hit(H.size()),hitIdx(n,vector<vector<int>>(d)),stats(st){for(auto&h:H){R=max(R,h.l);A=max(A,h.s);B=max(B,h.t);}Kmax=max(R,A+B-1);emax=n*(d-1);profiles.resize(Kmax+1);for(int j=0;j<(int)H.size();++j){for(int i=0;i<n;++i){cap[j][i]=(H[j].z[i]+d-1)/d;int x=H[j].z[i]%d;hitIdx[i][(x+d-1)%d].push_back(j);if(x==1)hit[j]|=1<<i;}gain[j]=H[j].l-sum(cap[j]);}}
 int max_box(const V&lo,const V&hi,const vector<V>&block,int best){if(sum(hi)<=best)return best;for(auto&b:block)if(le(b,hi)){for(int i=0;i<n;++i)if(b[i]>lo[i]){V next=hi;next[i]=b[i]-1;best=max_box(lo,next,block,best);}return best;}return sum(hi);}
 void add(const V&q,int g,int E,const vector<V>&block){++stats.env;int K=sum(q)+g+1;assert(K>=1);V hi(n);bool ray=false;for(int i=0;i<n;++i){int top=1000000;for(auto&b:block){bool good=true;for(int j=0;j<n;++j)if(i!=j&&b[j]>q[j])good=false;if(good)top=min(top,b[i]-1);}if(top==1000000){ray=true;break;}assert(top>=q[i]);hi[i]=top;}int end;if(ray){++stats.rays;end=Kmax;}else{++stats.finite;end=max_box(q,hi,block,sum(q))+g+1;} // even if envelope starts beyond prior bound, no effect at bound unless ray; assert by theorem.
   if(K>Kmax){cerr<<"unexpected late minimal envelope K="<<K<<" bound="<<Kmax<<"\n";abort();}
   for(int k=K;k<=min(end,Kmax);++k)profiles[k].insert(E);
 }
 void evaluate(int rsum){++stats.residues;const int full=(1<<n)-1;V cov(n+1);for(int h=0;h<(int)H.size();++h)if(gain[h]>=0){assert(gain[h]<=n);cov[gain[h]]|=hit[h];}for(int g=0;g<=n;++g)if(cov[g]==full){int E=rsum-d*(g+1)+1;if(E<0)continue;++stats.eligible;vector<V> block;for(int h=0;h<(int)H.size();++h)if(gain[h]>g)insert_min(block,cap[h]);vector<vector<V>> req(n);bool good=true;for(int i=0;i<n;++i){for(int h:hitIdx[i][r[i]])if(gain[h]==g){V c=cap[h];c[i]=max(0,c[i]-1);if(!blocked(c,block))insert_min(req[i],move(c));}if(req[i].empty()){good=false;break;}}if(!good)continue;sort(req.begin(),req.end(),[](auto&a,auto&b){return a.size()<b.size();});vector<V> env{V(n)};for(auto&choices:req){vector<V> next;for(auto&q:env)for(auto&b:choices){auto c=vmax(q,b);if(!blocked(c,block))insert_min(next,move(c));}env=move(next);if(env.empty())break;}for(auto&q:env)add(q,g,E,block);}}
 void change(int i,int to){int from=r[i];if(from==to)return;int bit=1<<i;for(int h:hitIdx[i][from])hit[h]^=bit;for(int h:hitIdx[i][to])hit[h]^=bit;for(int h=0;h<(int)H.size();++h){int x=H[h].z[i];int c=(x-to+d-1)/d;assert(c>=0);gain[h]+=cap[h][i]-c;cap[h][i]=c;}r[i]=to;}
 void enumerate(int j=0,int s=0){if(j==n){evaluate(s);return;}int low=j&&p[j]==p[j-1]?r[j-1]:0;for(int x=low;x<d;++x)if(!hitIdx[j][x].empty()){change(j,x);enumerate(j+1,s+x);}change(j,0);}
 void run(){enumerate();for(int k=1;k<=Kmax;++k)assert(!profiles[k].empty());int full=Kmax,v=Kmax;while(full>1&&profiles[full-1]==profiles[Kmax])--full;while(v>1&&*profiles[v-1].begin()==*profiles[Kmax].begin())--v;stats.maxDefectThreshold=max(stats.maxDefectThreshold,full);stats.maxMinThreshold=max(stats.maxMinThreshold,v);stats.maxExcess=max(stats.maxExcess,v-R);stats.maxFullExcess=max(stats.maxFullExcess,full-R);if(v>R||full>R){if(v>R)++stats.lateMin;if(full>R)++stats.lateFull;cout<<"LATE d="<<d<<" n="<<n<<" R="<<R<<" A="<<A<<" B="<<B<<" v="<<v<<" full="<<full<<" uv=";for(auto [u,w]:p)cout<<u<<","<<w<<";";cout<<" profiles=";for(int k=R;k<=Kmax;++k){cout<<k<<":";for(int e:profiles[k])cout<<e<<",";cout<<"/";}cout<<endl;}}
};
void examine(int d,const vector<P>&p,Counts& st){++st.pairs;vector<P> sw;for(auto [a,b]:p)sw.emplace_back(b,a);sort(sw.begin(),sw.end());if(p>sw||all_of(p.begin(),p.end(),[](P x){return x.first==x.second;})){--st.pairs;return;}int g1=d,g2=d;for(auto [a,b]:p){g1=gcd(g1,a);g2=gcd(g2,b);}int L1=d/g1,L2=d/g2;set<V> s;for(int k=1;k<L1;++k){V r;for(auto [a,b]:p)r.push_back(k*a%d);s.insert(r);}bool dep=false;for(int k=1;k<L2&&!dep;++k){V r;for(auto [a,b]:p)r.push_back(k*b%d);dep=s.count(r);}if(!dep)return;auto H=irreducible(d,p,L1,L2);int R=0,A=0,B=0;for(auto&h:H){R=max(R,h.l);A=max(A,h.s);B=max(B,h.t);}if(R>=A+B-1)return;++st.dependent;Solver(d,p,move(H),st).run();}
void list(int d,int n,int a,int b,P prev,vector<P>&p,Counts& st){if(n==0){if(a==0&&b==0)examine(d,p,st);return;}if(a<n||b<n)return;for(int x=prev.first;x<=a-n+1;++x)for(int y=(x==prev.first?prev.second:1);y<=b-n+1;++y){p.emplace_back(x,y);list(d,n-1,a-x,b-y,{x,y},p,st);p.pop_back();}}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):8,hi=argc>2?atoi(argv[2]):14,nlo=argc>3?atoi(argv[3]):3,nhi=argc>4?atoi(argv[4]):4;for(int d=lo;d<=hi;++d)for(int n=nlo;n<=nhi&&n<=d;++n){Counts st;vector<P> p;list(d,n,d,d,{1,1},p,st);cout<<"DONE d="<<d<<" n="<<n<<" pairs="<<st.pairs<<" strong="<<st.dependent<<" residues="<<st.residues<<" eligible="<<st.eligible<<" env="<<st.env<<" rays="<<st.rays<<" finite="<<st.finite<<" lateFull="<<st.lateFull<<" lateMin="<<st.lateMin<<" maxFullExcess="<<st.maxFullExcess<<" maxMinExcess="<<st.maxExcess<<endl;}}
