// All-order response certificates for minimum root three-cuts.
// g++ -O3 -std=c++17 ThreeCutResponse108.cpp && ./a.out
// No graph-order or number-of-groups cutoff: both closures run until stable.
#include <array>
#include <vector>
#include <unordered_map>
#include <unordered_set>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <cassert>
#include <map>
using namespace std;using U=uint64_t;
int add[64][64],sub[64][64];
int ix(int a,int b,int c){return a+4*b+16*c;}array<int,3>v(int i){return {i&3,(i>>2)&3,(i>>4)&3};}
U ss(U A,U B){if(__builtin_popcountll(A)>__builtin_popcountll(B))swap(A,B);U C=0;while(A){int i=__builtin_ctzll(A);A&=A-1;U b=B;while(b){int j=__builtin_ctzll(b);b&=b-1;C|=U(1)<<add[i][j];}}return C;}
using C=array<int,3>;struct State{U m;int c;int f;int p;int three;bool operator==(const State&o)const{return m==o.m&&c==o.c&&f==o.f&&p==o.p&&three==o.three;}};struct Hash{size_t operator()(const State&s)const{return hash<U>{}(s.m ^ (U(((s.c*4+s.f)*8+s.p)*2+s.three)*0x9e3779b97f4a7c15ULL));}};
struct Type{U mask;C credit;int f;int p;int three;};
int extend(int m,C c){auto x=v(m);for(int i=0;i<3;i++)x[i]=min(3,x[i]+c[i]);return ix(x[0],x[1],x[2]);}
struct Masks{vector<U>A3,B2,A3g4,B2g3;};
Masks closure(int k,int want){vector<Type>ts;
 for(int a=0;a<=5;a++)for(int b=0;b<=(k>=2?5:0);b++)for(int c=0;c<=(k>=3?5:0);c++)if(a+b+c>=2)for(int p=0;p<2;p++){U M=0;vector<int>vv;for(int x=0;x<=min(a,3);x++)for(int y=0;y<=min(b,3);y++)for(int z=0;z<=min(c,3);z++)if((x+y+z)%2==p)vv.push_back(ix(x,y,z));for(int x:vv)M|=U(1)<<sub[x][vv[0]];ts.push_back({M,{min(a,b+c),min(b,a+c),min(c,a+b)},min(2,a+b+c-2),(a%2)+2*(b%2)+4*(c%2),a+b+c==3});}
 vector<State>q={{1,0,0,0,0}};unordered_set<State,Hash>seen;seen.insert(q[0]);unordered_set<U>A3,B2,A3g4,B2g3;
 for(size_t h=0;h<q.size();h++){auto s=q[h];auto c=v(s.c);int credit=k==1?3:*min_element(c.begin(),c.begin()+k);if(s.p==want&&credit>=3&&!s.three){A3.insert(s.m);if(s.f>=2)A3g4.insert(s.m);}if(s.p==want&&credit>=2){B2.insert(s.m);if(s.f>=1)B2g3.insert(s.m);}for(auto t:ts){State z{ss(s.m,t.mask),extend(s.c,t.credit),max(s.f,t.f),s.p^t.p,s.three|t.three};if(seen.insert(z).second)q.push_back(z);}}
 assert(q.size()==(k==1?8:k==2?179:29781));
 assert(A3.size()==(k==1?2:k==2?1:86));
 assert(A3g4.size()==(k==1?1:k==2?1:78));
 assert(B2.size()==(k==1?2:k==2?11:1243));
 assert(B2g3.size()==(k==1?1:k==2?11:1194));
 cout<<"rows "<<k<<" states "<<q.size()<<" masks A3 "<<A3.size()<<" A3g4 "<<A3g4.size()<<" B2 "<<B2.size()<<" B2g3 "<<B2g3.size()<<"\n";return {{A3.begin(),A3.end()},{B2.begin(),B2.end()},{A3g4.begin(),A3g4.end()},{B2g3.begin(),B2g3.end()}};}
// Check full response by testing the quotient of all counts by component phase shifts.
// This small implementation builds complete count response by addition.
void check(int a,int b,vector<pair<int,int>>edges,vector<U>const&A,vector<U>const&B){int k=a+b,N=1<<(2*k),goal=N/2;vector<int>parent(k);for(int i=0;i<k;i++)parent[i]=i;auto find=[&](int i){while(i!=parent[i])i=parent[i];return i;};for(auto[u,w]:edges){w+=a;parent[find(u)]=find(w);}vector<int>comp;for(int i=0;i<k;i++){if(find(i)==i)comp.push_back(i);}
 auto addk=[&](int x,int y){int z=0;for(int i=0;i<k;i++)z|=((((x>>(2*i))&3)+((y>>(2*i))&3))&3)<<(2*i);return z;};vector<int>shifts;for(int x=0;x<8;x++)for(int s=0;s<(1<<(int)comp.size());s++){int z=0;
  for(int j=0;j<(int)edges.size();j++)if(x>>j&1){auto[u,w]=edges[j];z=addk(z,(1<<(2*u))+(1<<(2*(a+w))));}
  int t=0;for(int i=0;i<k;i++){int ci=find(i);int l=find_if(comp.begin(),comp.end(),[&](int v){return v==ci;})-comp.begin();if(s>>l&1)t|=2<<(2*i);}shifts.push_back(addk(z,t));}
 sort(shifts.begin(),shifts.end());shifts.erase(unique(shifts.begin(),shifts.end()),shifts.end());
 long long bad=0;int minsz=goal;map<int,int>badsize;vector<int>seen(N);int stamp=0;for(U aa:A)for(U bb:B){int sz=0;stamp++;U at=aa;while(at&&sz<goal){int i=__builtin_ctzll(at);at&=at-1;U bt=bb;while(bt&&sz<goal){int j=__builtin_ctzll(bt);bt&=bt-1;int z=i+(j<<(2*a));for(int sh:shifts){int w=addk(z,sh);if(seen[w]!=stamp){seen[w]=stamp;sz++;}}}}if(sz<goal){bad++;badsize[sz]++;if(bad<=2)cout<<"  witness "<<hex<<aa<<" "<<bb<<dec<<" sz "<<sz<<"\n";}minsz=min(minsz,sz);}
 cout<<"check "<<a<<"x"<<b<<" comp "<<comp.size()<<" pairs "<<A.size()*B.size()<<" bad "<<bad<<" min "<<minsz<<" goal "<<goal<<"\n";for(auto[k,v]:badsize)cout<<"  "<<k<<" "<<v<<"\n";
 assert(bad==0 && minsz==goal);
}
// Matching: combine the three rows after complementing the second shore.
// Five singleton cut credits force full response or one signed-sum subgroup.
void matching(){
 U E=0;for(int i=0;i<64;i++){auto a=v(i);if((a[0]+a[1]+a[2])%2==0)E|=U(1)<<i;}
 vector<Type>ts;
 for(int a=0;a<=5;a++)for(int b=0;b<=5;b++)for(int c=0;c<=5;c++)if(a+b+c>=2)for(int p=0;p<2;p++){
  vector<int>vv;for(int x=0;x<=min(a,3);x++)for(int y=0;y<=min(b,3);y++)for(int z=0;z<=min(c,3);z++)if((x+y+z)%2==p)vv.push_back(ix(x,y,z));
  U M=0;for(int x:vv)M|=U(1)<<sub[x][vv[0]];
  ts.push_back({M,{min(a,b+c),min(b,a+c),min(c,a+b)},0,0,0});
 }
 auto extend5=[](int m,C c){C x={m%6,m/6%6,m/36};for(int i=0;i<3;i++)x[i]=min(5,x[i]+c[i]);return x[0]+6*x[1]+36*x[2];};
 vector<State>q={{1,0,0,0,0}};unordered_set<State,Hash>seen;seen.insert(q[0]);unordered_set<U>fails;
 for(size_t h=0;h<q.size();h++){auto s=q[h];C c={s.c%6,s.c/6%6,s.c/36};if(*min_element(c.begin(),c.end())>=5)fails.insert(s.m);for(auto t:ts){U z=ss(s.m,t.mask);if(z==E)continue;State n{z,extend5(s.c,t.credit),0,0,0};if(seen.insert(n).second)q.push_back(n);}}
 unordered_set<U>kernels;for(int sign=0;sign<4;sign++){U K=0;for(int i=0;i<64;i++){auto a=v(i);if((a[0]+((sign&1)?-a[1]:a[1])+((sign&2)?-a[2]:a[2]))%4==0)K|=U(1)<<i;}kernels.insert(K);}
 assert(q.size()==13075 && fails==kernels && kernels.size()==4);
 cout<<"matching closure: "<<q.size()<<" nonfull states, exactly "<<fails.size()<<" signed kernels at cut credit five\n";
}
int main(){for(int i=0;i<64;i++){auto a=v(i);for(int j=0;j<64;j++){auto b=v(j);add[i][j]=ix((a[0]+b[0])%4,(a[1]+b[1])%4,(a[2]+b[2])%4);sub[i][j]=ix((a[0]-b[0]+4)%4,(a[1]-b[1]+4)%4,(a[2]-b[2]+4)%4);}}matching();auto a=closure(1,0),b=closure(2,1),c=closure(3,0);
 check(2,2,{{0,0},{0,1},{1,0}},b.A3g4,b.B2g3);
 check(2,3,{{0,0},{0,1},{1,2}},b.A3g4,c.B2g3);
 check(3,2,{{0,0},{1,0},{2,1}},c.A3g4,b.B2g3);
 check(3,2,{{0,0},{1,0},{2,1}},c.A3,b.B2g3);
 check(1,3,{{0,0},{0,1},{0,2}},a.A3g4,c.B2g3);
 check(3,1,{{0,0},{1,0},{2,0}},c.A3,a.B2g3);
}
