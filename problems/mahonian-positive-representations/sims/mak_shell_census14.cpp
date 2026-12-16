#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <map>
#include <tuple>
#include <vector>
using namespace std;
using I=int64_t;
using Par=array<int,19>;
struct Word {array<int,19> f{};int m=0,g=0,p=-1;};
int typ(int a,int b,int c){int r=(a>b)+(a>c),s=(b>a)+(b>c);return 2*r+s-(s>r);}
vector<Word> words(int n){vector<Word> out;vector<int>w(n);iota(w.begin(),w.end(),0);do{Word z;int a=w[0],d=w[n-1],g=w[1]>w[2],h=w[n-3]>w[n-2],i=(a>w[1])+(a>w[2]),j=(d>w[n-3])+(d>w[n-2]);z.g=g;if(i)z.f[2*g+i-1]++;z.f[4+3*h+j]++;z.f[10]=a>d;for(int k=1;k+1<n;++k)if(min(w[k],w[k+1])>a)z.f[11]+=w[k]<w[k+1]?1:-1;for(int k=0;k+1<n-1;++k)if(max(w[k],w[k+1])<d)z.f[12]+=w[k]>w[k+1]?1:-1;for(int k=1;k<n-3;++k){z.p=typ(w[k],w[k+1],w[k+2]);z.f[13+z.p]++;}for(int k=0;k+1<n;++k)if(w[k]>w[k+1]){++z.m;for(int l=k+2;l<n;++l)z.m+=w[l]<w[k];for(int l=0;l<k;++l)z.m+=w[l]<w[k+1];}out.push_back(z);}while(next_permutation(w.begin(),w.end()));return out;}
vector<int> target(int n){vector<int> h{1};for(int i=1;i<=n;++i){vector<int> t(h.size()+i-1);for(int j=0;j<(int)h.size();++j)for(int k=0;k<i;++k)t[j+k]+=h[j];h=t;}return h;}
int eval(const Word&w,const Par&p){int x=w.m;for(int i=0;i<19;++i)x+=w.f[i]*p[i];return x;}
bool check(const vector<Word>&ws,const Par&p,const vector<int>&t){auto h=t;for(auto&w:ws){int x=eval(w,p);if(x<0||x>=(int)h.size()||--h[x]<0)return false;}return all_of(h.begin(),h.end(),[](int x){return x==0;});}
const int rows[8]={0,1,2,3,5,6,7,9};
const int inv[2][8][8]={
 {{2,-3,2,-2,-2,1,3,-1},{3,-4,2,-4,-2,3,4,-2},{0,0,1,0,0,0,0,0},{-1,2,-1,1,1,0,-1,0},{-3,4,-2,4,2,-2,-4,2},{-1,1,-1,1,1,-1,-1,1},{1,-1,0,-1,0,1,1,-1},{-1,1,-1,1,1,0,-1,0}},
 {{-1,0,0,1,0,0,0,0},{-3,2,0,2,0,-1,-2,2},{-2,2,-1,2,2,0,-2,0},{0,1,0,0,0,0,0,0},{1,0,0,0,0,0,0,0},{1,-1,0,-1,0,0,1,0},{-1,1,-1,1,1,0,-1,0},{1,-1,0,-1,0,1,1,-1}}
};
struct Table {array<int,5> local;array<int,3> shared;array<int,7> hist;};
using Key=tuple<array<int,3>,array<int,7>>;
vector<Table> enumerate4(const vector<Word>&all,int g){vector<Word>w;for(auto&z:all)if(z.g==g)w.push_back(z);assert(w.size()==12);int cols[8]={2*g,2*g+1,4+3*g,5+3*g,6+3*g,10,11,12};for(int i=0;i<8;++i)for(int j=0;j<8;++j){int k=0;for(int a=0;a<8;++a)k+=inv[g][i][a]*w[rows[a]].f[cols[j]];assert(k==(i==j));}auto tgt=target(4);vector<Table> out;array<int,8> s{};for(int a=0;a<5764801;++a){int v=a;array<int,7> h{};bool ok=true;for(int j=0;j<8;++j){int x=v%7;v/=7;if(++h[x]>tgt[x]){ok=false;break;}s[j]=x-w[rows[j]].m;}if(!ok)continue;array<int,8> p{};for(int i=0;i<8;++i)for(int j=0;j<8;++j)p[i]+=inv[g][i][j]*s[j];for(int k:{4,8,10,11}){int x=w[k].m;for(int i=0;i<8;++i)x+=w[k].f[cols[i]]*p[i];if(x<0||x>6||++h[x]>tgt[x]){ok=false;break;}}if(ok){Table z;copy_n(p.begin(),5,z.local.begin());copy_n(p.begin()+5,3,z.shared.begin());z.hist=h;out.push_back(z);}}return out;}
struct Shift{int t;array<int,11> h;};
// Same exhaustive S4/S5 reconstruction with an arbitrary integral macro offset.
void solve(int norm,int b2,vector<int> shell,vector<vector<int>> offsets){
auto w4=words(4),w5=words(5),w6=words(6),w7=words(7),w8=words(8);
vector<vector<Word>*> ww{&w4,&w5,&w6,&w7,&w8};
for(int n=0;n<5;++n){assert(ww[n]->size()==offsets[n].size());for(int j=0;j<(int)offsets[n].size();++j)(*ww[n])[j].m+=offsets[n][j];}
auto t4=target(4),t5=target(5),t6=target(6),t7=target(7),t8=target(8);
auto A=enumerate4(w4,0),B=enumerate4(w4,1);cout<<"S4 group tables "<<A.size()<<" "<<B.size()<<endl;
map<Key,vector<array<int,5>>> join;for(auto&b:B)join[{b.shared,b.hist}].push_back(b.local);
I count4=0,count5=0,count6=0,count7=0,count5before=0,base5=0;
vector<Par> survivors;array<vector<Word>,6> groups;
for(auto&w:w5){assert(w.p>=0);groups[w.p].push_back(w);}for(auto&v:groups)assert(v.size()==20);
const int weight[6]={-5,3,2,-3,-2,5};
for(auto&a:A){array<int,7> h;for(int k=0;k<7;++k)h[k]=t4[k]-a.hist[k];auto it=join.find({a.shared,h});if(it==join.end())continue;
for(auto&b:it->second){++count4;Par p{};for(int g=0;g<2;++g){const auto&u=g?b:a.local;p[2*g]=u[0];p[2*g+1]=u[1];copy_n(u.begin()+2,3,p.begin()+4+3*g);}copy_n(a.shared.begin(),3,p.begin()+10);assert(check(w4,p,t4));
array<vector<Shift>,6> shifts;bool ok=true;
for(int j=0;j<6;++j){int lo=999,hi=-999;array<int,20> r{};for(int k=0;k<20;++k){r[k]=eval(groups[j][k],p);lo=min(lo,r[k]);hi=max(hi,r[k]);}
for(int t=-lo;t<=10-hi;++t){Shift sh{};sh.t=t;bool good=true;for(int x:r)if(++sh.h[x+t]>t5[x+t]){good=false;break;}if(good)shifts[j].push_back(sh);}if(shifts[j].empty()){ok=false;break;}}
if(!ok)continue;++base5;array<int,6> order{0,1,2,3,4,5};sort(order.begin(),order.end(),[&](int i,int j){return shifts[i].size()<shifts[j].size();});array<int,11> rem;copy_n(t5.begin(),11,rem.begin());
auto dfs=[&](auto&&self,int k,int wsum,int tsum)->void{
if(k==6){assert(all_of(rem.begin(),rem.end(),[](int x){return x==0;}));assert(tsum==0);++count5before;
if(norm+2*b2+24*(wsum-6*p[11]+4*p[12])!=0)return;
++count5;assert(check(w5,p,t5));if(!check(w6,p,t6))return;++count6;if(!check(w7,p,t7))return;++count7;if(check(w8,p,t8))survivors.push_back(p);return;}
int j=order[k];for(auto&s:shifts[j]){bool good=true;for(int i=0;i<11;++i)if(s.h[i]>rem[i]){good=false;break;}if(!good)continue;for(int i=0;i<11;++i)rem[i]-=s.h[i];p[13+j]=s.t;self(self,k+1,wsum+weight[j]*s.t,tsum+s.t);for(int i=0;i<11;++i)rem[i]+=s.h[i];p[13+j]=0;}};
dfs(dfs,0,0,0);
}}
cout<<"S4 pairs "<<count4<<" S5 nonempty bases "<<base5<<" S5 hist "<<count5before<<" S5 hist+cov "<<count5<<" S6 "<<count6<<" S7 "<<count7<<endl;
cout<<"S8 survivors "<<survivors.size()<<endl;
for(auto&p:survivors){cout<<"SOLUTION "<<norm<<" ";for(int x:shell)cout<<x<<" ";for(int x:p)cout<<x<<" ";cout<<endl;}
}
int main(){int N;cin>>N;for(int k=0;k<N;++k){int norm,b2;cin>>norm>>b2;vector<int> shell(15);for(int&x:shell)cin>>x;vector<vector<int>> offsets(5);int fac=6;for(int n=4;n<=8;++n){fac*=n;offsets[n-4].resize(fac);for(int&x:offsets[n-4])cin>>x;}cout<<"CASE "<<k<<" norm "<<norm<<" b "<<b2<<" macro ";for(int x:shell)cout<<x<<",";cout<<endl;solve(norm,b2,shell,offsets);}return 0;}
