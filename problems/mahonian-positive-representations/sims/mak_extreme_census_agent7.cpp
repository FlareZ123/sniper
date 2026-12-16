// A7 extreme-slope-gated exact shell census, adapted from A14's S4/S5 shift join.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <numeric>
#include <map>
#include <tuple>
#include <vector>
#include <memory>
#include <limits>
#include <chrono>
using namespace std;using I=int64_t;using U=uint64_t;using Par=array<int,19>;using Y=array<int,15>;
struct Word {array<int,19> f{};int m=0,g=0,p=-1,xi=-1,zi=-1;};
int typ(int a,int b,int c){int r=(a>b)+(a>c),s=(b>a)+(b>c);return 2*r+s-(s>r);}
vector<Word> words(int n){vector<Word> out;vector<int>w(n);iota(w.begin(),w.end(),0);do{Word z;int a=w[0],d=w[n-1],g=w[1]>w[2],h=w[n-3]>w[n-2],i=(a>w[1])+(a>w[2]),j=(d>w[n-3])+(d>w[n-2]);z.g=g;if(i){z.xi=2*g+i-1;z.f[z.xi]++;}z.zi=4+3*h+j;z.f[z.zi]++;z.f[10]=a>d;for(int k=1;k+1<n;++k)if(min(w[k],w[k+1])>a)z.f[11]+=w[k]<w[k+1]?1:-1;for(int k=0;k+1<n-1;++k)if(max(w[k],w[k+1])<d)z.f[12]+=w[k]>w[k+1]?1:-1;for(int k=1;k<n-3;++k){z.p=typ(w[k],w[k+1],w[k+2]);z.f[13+z.p]++;}for(int k=0;k+1<n;++k)if(w[k]>w[k+1]){++z.m;for(int l=k+2;l<n;++l)z.m+=w[l]<w[k];for(int l=0;l<k;++l)z.m+=w[l]<w[k+1];}out.push_back(z);}while(next_permutation(w.begin(),w.end()));return out;}
vector<int> target(int n){vector<int> h{1};for(int i=1;i<=n;++i){vector<int> t(h.size()+i-1);for(int j=0;j<(int)h.size();++j)for(int k=0;k<i;++k)t[j+k]+=h[j];h=t;}return h;}
int eval(const Word&w,const Par&p){int x=w.m;for(int i=0;i<19;++i)x+=w.f[i]*p[i];return x;}
bool check(const vector<Word>&ws,const Par&p,const vector<int>&t){auto h=t;for(auto&w:ws){int x=eval(w,p);if(x<0||x>=(int)h.size()||--h[x]<0)return false;}return all_of(h.begin(),h.end(),[](int x){return x==0;});}
const int rows[8]={0,1,2,3,5,6,7,9},other[4]={4,8,10,11};
const int inv[2][8][8]={
 {{2,-3,2,-2,-2,1,3,-1},{3,-4,2,-4,-2,3,4,-2},{0,0,1,0,0,0,0,0},{-1,2,-1,1,1,0,-1,0},{-3,4,-2,4,2,-2,-4,2},{-1,1,-1,1,1,-1,-1,1},{1,-1,0,-1,0,1,1,-1},{-1,1,-1,1,1,0,-1,0}},
 {{-1,0,0,1,0,0,0,0},{-3,2,0,2,0,-1,-2,2},{-2,2,-1,2,2,0,-2,0},{0,1,0,0,0,0,0,0},{1,0,0,0,0,0,0,0},{1,-1,0,-1,0,0,1,0},{-1,1,-1,1,1,0,-1,0},{1,-1,0,-1,0,1,1,-1}}
};
using Small=array<int16_t,8>;using Profile=array<int,4>;
struct Pre {Small p;array<int16_t,4> rest;uint32_t hist;};
struct Table {U key;array<int16_t,5> local;};
// Pack alpha,beta first; C and histogram afterwards. No hash collision.
U key(int al,int be,int C,uint32_t h){assert(abs(al)<2048&&abs(be)<2048&&abs(C)<2048);return (U(al+2048)<<52)|(U(be+2048)<<40)|(U(C+2048)<<28)|U(h);}
int sharedC(U k){return int((k>>28)&4095)-2048;}
uint32_t hist(U k){return k&((1u<<28)-1);}
uint32_t tgt4=0;
vector<Pre> pre[2];array<vector<Word>,2> base4;
map<Profile,shared_ptr<vector<Table>>> cache[2];
I built[2]={},hits[2]={};
void init(){auto w4=words(4);auto t=target(4);for(int j=0;j<7;++j)tgt4|=uint32_t(t[j])<<(4*j);for(auto&w:w4)base4[w.g].push_back(w);
for(int g=0;g<2;++g){const auto&w=base4[g];int cols[8]={2*g,2*g+1,4+3*g,5+3*g,6+3*g,10,11,12};for(int i=0;i<8;++i)for(int j=0;j<8;++j){int k=0;for(int a=0;a<8;++a)k+=inv[g][i][a]*w[rows[a]].f[cols[j]];assert(k==(i==j));}
array<int,8>s{};array<int,7>h{};auto rec=[&](auto&&self,int k,uint32_t hp)->void{if(k==8){Pre z{};z.hist=hp;for(int i=0;i<8;++i){int v=0;for(int j=0;j<8;++j)v+=inv[g][i][j]*s[j];assert(abs(v)<32768);z.p[i]=v;}for(int k=0;k<4;++k){int v=0;for(int j=0;j<8;++j)v+=w[other[k]].f[cols[j]]*z.p[j];assert(abs(v)<32768);z.rest[k]=v;}pre[g].push_back(z);return;}for(int v=0;v<=6;++v)if(h[v]<t[v]){++h[v];s[k]=v;self(self,k+1,hp+(1u<<(4*v)));--h[v];}};rec(rec,0,0);assert(pre[g].size()==2356634);}
}
shared_ptr<vector<Table>> tables(int g,const Profile&r){auto it=cache[g].find(r);if(it!=cache[g].end()){hits[g]++;return it->second;}built[g]++;auto out=make_shared<vector<Table>>();for(auto&z:pre[g]){auto h=z.hist;bool ok=true;for(int j=0;j<4;++j){int v=int(z.rest[j])+r[j];if(v<0||v>6){ok=false;break;}h+=1u<<(4*v);if(((h>>(4*v))&15)>((tgt4>>(4*v))&15)){ok=false;break;}}if(ok){Table t;t.key=key(z.p[6],z.p[7],z.p[5],h);copy_n(z.p.begin(),5,t.local.begin());out->push_back(t);}}sort(out->begin(),out->end(),[](const Table&a,const Table&b){return a.key<b.key;});if(cache[g].size()>=96)cache[g].clear();cache[g].emplace(r,out);return out;}
struct Shift{int t;array<uint8_t,11> h;};
const int weight[6]={-5,3,2,-3,-2,5};
struct Group5 {vector<Shift> sh;int lo=0;array<int,11> lookup{};};
bool make_shifts(const vector<Word>&ws,const Par&p,const vector<int>&t,Group5&out,int fixed=99999){int lo=99999,hi=-99999;array<int,20> r{};assert(ws.size()==20);for(int k=0;k<20;++k){auto&w=ws[k];int v=w.m+(w.xi<0?0:p[w.xi])+p[w.zi]+w.f[10]*p[10]+w.f[11]*p[11]+w.f[12]*p[12];r[k]=v;lo=min(lo,v);hi=max(hi,v);}out.sh.clear();out.lookup.fill(-1);out.lo=-lo;if(hi-lo>10)return false;int l=-lo,h=10-hi;if(fixed!=99999){l=max(l,fixed);h=min(h,fixed);}for(int v=l;v<=h;++v){Shift s{};s.t=v;bool ok=true;for(int x:r)if(++s.h[x+v]>t[x+v]){ok=false;break;}if(ok){out.lookup[v+lo]=out.sh.size();out.sh.push_back(s);}}return !out.sh.empty();}
const Shift* get(const Group5&g,int t){int i=t-g.lo;if(i<0||i>10||g.lookup[i]<0)return nullptr;return &g.sh[g.lookup[i]];}
bool addhist(array<int,11>&r,const Shift&s){for(int i=0;i<11;++i)if(r[i]<s.h[i])return false;for(int i=0;i<11;++i)r[i]-=s.h[i];return true;}
void restore(array<int,11>&r,const Shift&s){for(int i=0;i<11;++i)r[i]+=s.h[i];}
struct Pair {int al,be,t0,t5;};
struct Task {int q;I u3,ca,cb;Y y;vector<Pair> pairs;array<array<int,8>,2> shift;array<Profile,2> r;};
vector<Word> wbase[3];vector<Y> offs[3];Y b2;
struct Counts{I tasks=0,aentries=0,c4=0,groups=0,c5=0,c6=0;};map<int,Counts> counts;
void apply(vector<Word>&ws,vector<Y>const&off,Y const&y){assert(ws.size()==off.size());for(size_t i=0;i<ws.size();i++)for(int j=0;j<15;j++)ws[i].m+=off[i][j]*y[j];}
void profiles(Task&t){auto ws=wbase[0];apply(ws,offs[0],t.y);array<vector<Word>,2>wg;for(auto&w:ws)wg[w.g].push_back(w);for(int g=0;g<2;g++){int cols[8]={2*g,2*g+1,4+3*g,5+3*g,6+3*g,10,11,12};for(int i=0;i<8;i++)for(int j=0;j<8;j++)t.shift[g][i]+=inv[g][i][j]*wg[g][rows[j]].m;for(int k=0;k<4;k++){int v=wg[g][other[k]].m;for(int j=0;j<8;j++)v-=wg[g][other[k]].f[cols[j]]*t.shift[g][j];t.r[g][k]=v;}}}
void solve(Task const&t){auto&Acount=counts[t.q];Acount.tasks++;auto A=tables(0,t.r[0]),B=tables(1,t.r[1]);auto w5=wbase[1];apply(w5,offs[1],t.y);array<vector<Word>,6> groups;for(auto&w:w5){assert(w.p>=0);groups[w.p].push_back(w);}auto t5=target(5),t6=target(6);int b=inner_product(b2.begin(),b2.end(),t.y.begin(),0);assert((t.q+2*b)%24==0);int W0=-(t.q+2*b)/24;
for(auto P:t.pairs){int al=P.al,be=P.be;assert(t.u3+t.ca*al+t.cb*be+5184*(P.t0+P.t5)==0);int S=P.t0+P.t5,W=W0+6*al-4*be;int x=al+t.shift[0][6],z=be+t.shift[0][7];U low=key(x,z,-2047,0),high=key(x,z,2047,(1u<<28)-1);auto aa=lower_bound(A->begin(),A->end(),low,[](auto&a,U k){return a.key<k;});for(;aa!=A->end()&&aa->key<=high;++aa){Acount.aentries++;auto&a=*aa;int C=sharedC(a.key)-t.shift[0][5];U k=key(al+t.shift[1][6],be+t.shift[1][7],C+t.shift[1][5],tgt4-hist(a.key));auto it=lower_bound(B->begin(),B->end(),k,[](auto&a,U k){return a.key<k;});for(;it!=B->end()&&it->key==k;++it){Acount.c4++;Par p{};for(int i=0;i<5;++i){int l=a.local[i]-t.shift[0][i],r=it->local[i]-t.shift[1][i];if(i<2){p[i]=l;p[2+i]=r;}else{p[4+i-2]=l;p[7+i-2]=r;}}p[10]=C;p[11]=al;p[12]=be;
array<Group5,6> gs;bool ok=true;for(int j:{0,5,1,2,3,4})if(!make_shifts(groups[j],p,t5,gs[j],j==0?P.t0:j==5?P.t5:99999)){ok=false;break;}if(!ok)continue;Acount.groups++;
const Shift*s0=get(gs[0],P.t0),*s5=get(gs[5],P.t5);assert(s0&&s5);array<int,11> rem;copy_n(t5.begin(),11,rem.begin());if(!addhist(rem,*s0)||!addhist(rem,*s5))continue;int wsum=W-weight[0]*P.t0-weight[5]*P.t5;array<int,4> ids{1,2,3,4};sort(ids.begin(),ids.end(),[&](int i,int j){return gs[i].sh.size()<gs[j].sh.size();});int a0=ids[0],a1=ids[1],b0=ids[2],b1=ids[3];
for(const auto&sa:gs[a0].sh){if(!addhist(rem,sa))continue;for(const auto&sb:gs[a1].sh){int sum=-S-sa.t-sb.t,wt=wsum-weight[a0]*sa.t-weight[a1]*sb.t;int num=wt-weight[b1]*sum,den=weight[b0]-weight[b1];if(num%den)continue;auto*sc=get(gs[b0],num/den);auto*sd=get(gs[b1],sum-num/den);if(!sc||!sd)continue;if(!addhist(rem,sb))continue;if(!addhist(rem,*sc)){restore(rem,sb);continue;}bool pass=true;for(int j=0;j<11;++j)if(rem[j]!=sd->h[j]){pass=false;break;}restore(rem,*sc);restore(rem,sb);if(!pass)continue;p[13]=P.t0;p[18]=P.t5;p[13+a0]=sa.t;p[13+a1]=sb.t;p[13+b0]=sc->t;p[13+b1]=sd->t;assert(accumulate(p.begin()+13,p.end(),0)==0);int wt0=0;for(int j=0;j<6;++j)wt0+=weight[j]*p[13+j];assert(wt0==W&&p[13]+p[18]==S);auto w4=wbase[0];apply(w4,offs[0],t.y);assert(check(w4,p,target(4))&&check(w5,p,t5));Acount.c5++;auto w6=wbase[2];apply(w6,offs[2],t.y);if(!check(w6,p,t6))continue;Acount.c6++;cout<<"SOLUTION "<<t.q;for(int y:t.y)cout<<' '<<y;for(int z:p)cout<<' '<<z;cout<<'\n'<<flush;}restore(rem,sa);}
}}}
}
int main(int argc,char**argv){assert(argc>=3);ifstream f(argv[1]);for(int i=0;i<3;i++){wbase[i]=words(i+4);offs[i].resize(wbase[i].size());for(auto&r:offs[i])for(int&v:r)f>>v;}for(int&v:b2)f>>v;assert(f);ifstream in(argv[2]);vector<Task> tasks;Task t{};int start=argc>3?stoi(argv[3]):0,end=argc>4?stoi(argv[4]):2184;while(in>>t.q>>t.u3>>t.ca>>t.cb){for(int&v:t.y)in>>v;int n;in>>n;t.pairs.resize(n);for(auto&v:t.pairs)in>>v.al>>v.be>>v.t0>>v.t5;if(t.q>=start&&t.q<=end){t.shift={};t.r={};profiles(t);tasks.push_back(t);}}assert(in.eof());sort(tasks.begin(),tasks.end(),[](auto&a,auto&b){return tie(a.r,a.q)<tie(b.r,b.q);});cerr<<"tasks "<<tasks.size()<<endl;init();size_t k=0;for(auto&t:tasks){solve(t);if(++k%1000==0)cerr<<"done "<<k<<"/"<<tasks.size()<<" cache builds "<<built[0]<<' '<<built[1]<<endl;}for(auto[q,c]:counts)cout<<"TOTAL "<<q<<' '<<c.tasks<<' '<<c.aentries<<' '<<c.c4<<' '<<c.groups<<' '<<c.c5<<' '<<c.c6<<'\n';cerr<<"cache builds "<<built[0]<<' '<<built[1]<<" hits "<<hits[0]<<' '<<hits[1]<<endl;}
