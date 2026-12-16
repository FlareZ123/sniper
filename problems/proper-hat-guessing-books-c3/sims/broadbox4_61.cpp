// Exact broad proper-part box optimization at k=4; Agent61, 2026-12-10.
// Completeness reduction in accompanying proof and box4_profiles61.py.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using A4=array<int,4>; using M=array<int,16>;
struct Stats { long long masks=0,size_ok=0,cap_ok=0,tested=0,bad=0; };
int globalBest=316; vector<pair<A4,M>> winners; map<A4,Stats> report;
vector<int> nonsingle;
int pop(int x){return __builtin_popcount((unsigned)x);}
int formula(const M& p,const A4& n){
 int I[16]={}; for(int m=1;m<16;m++)for(int j=m;j;j=(j-1)&m)I[j]+=p[m];
 int v=n[0]*n[1]*n[2]*n[3];
 for(int j=1;j<16;j++)if(pop(j)==2){int prod=1;for(int i=0;i<4;i++)if(!(j>>i&1))prod*=n[i];v-=I[j]*prod;}
 v+=I[3]*I[12]+I[5]*I[10]+I[9]*I[6];
 for(int i=0;i<4;i++)v+=2*I[15^(1<<i)]*n[i];
 return v-6*I[15];
}
void check(const A4& n,const M& p){
 auto& st=report[n];st.masks++;
 int s=accumulate(p.begin(),p.end(),0),card=formula(p,n);
 if(card<289||card+s>316)return; st.size_ok++;
 vector<int> V[4]; int next=0;
 for(int m=1;m<16;m++)for(int k=0;k<p[m];k++,next++)for(int i=0;i<4;i++)if(m>>i&1)V[i].push_back(next);
 assert(next==s&&s<=20);for(int i=0;i<4;i++)assert((int)V[i].size()==n[i]);
 vector<A4> tuples;array<bool,20> used{};
 map<int,int> ids;vector<A4> edges; vector<int> capacity,slotType;
 for(int a:V[0])for(int b:V[1])if(a!=b)for(int c:V[2])if(a!=c&&b!=c)for(int d:V[3])if(a!=d&&b!=d&&c!=d){
   A4 t={a,b,c,d};tuples.push_back(t);for(int v:t)used[v]=true;
   A4 ed;
   for(int i=0;i<4;i++){int key=i;for(int j=0;j<4;j++)if(i!=j)key=key*20+t[j];auto [it,fresh]=ids.emplace(key,ids.size());int u=it->second;if(fresh){capacity.push_back(0);slotType.push_back(i);}ed[i]=u;capacity[u]++;}
   edges.push_back(ed);
 }
 assert((int)tuples.size()==card);assert(count(used.begin(),used.end(),true)==s);
 vector<int> cap[4];for(size_t i=0;i<capacity.size();i++)cap[slotType[i]].push_back(capacity[i]);
 for(int i=0;i<4;i++)sort(cap[i].begin(),cap[i].end(),greater<int>());
 if(n!=A4{4,4,4,5}){
  A4 cs = n==A4{3,5,5,5} ? A4{2,4,4,4} : n==A4{4,4,5,5} ? A4{3,3,4,4} : A4{3,3,3,3};
  int slope=0,intercept=0; for(int i=0;i<4;i++){slope+=60/cs[i];for(int c:cap[i])intercept+=(60/cs[i])*max(0,c-cs[i]);}
  assert(slope>=60&&(slope-60)*289>=intercept);
 }else{
  assert(card==300&&s==16&&capacity.size()==295);
  assert(p[3]+p[5]+p[6]==1);
 }
 bool may=false;
 for(int e=289;e<=card;e++){int q=0;for(int i=0;i<4;i++){int sum=0;for(int c:cap[i]){sum+=c;q++;if(sum>=e)break;}assert(sum>=e);}if(q<e){may=true;break;}}
 if(!may)return;st.cap_ok++;
 st.tested++;vector<int> mate(capacity.size(),-1),seen(capacity.size(),-1);int matched=0;
 auto dfs=[&](auto&& self,int u,int stamp)->bool{for(int v:edges[u])if(seen[v]!=stamp){seen[v]=stamp;if(mate[v]<0||self(self,mate[v],stamp)){mate[v]=u;return true;}}return false;};
 for(int u=0;u<card;u++)if(dfs(dfs,u,u))matched++;
 if(matched==card)return;
 st.bad++;int cost=card+s;
 if(cost<globalBest){globalBest=cost;winners.clear();}
 if(cost==globalBest)winners.push_back({n,p});
}
void enumerate(int k,const A4& n,A4 rem,M& p){
 if(k==(int)nonsingle.size()){for(int i=0;i<4;i++)p[1<<i]=rem[i];check(n,p);return;}
 int m=nonsingle[k],lim=5;for(int i=0;i<4;i++)if(m>>i&1)lim=min(lim,rem[i]);
 for(int x=0;x<=lim;x++){p[m]=x;A4 r=rem;for(int i=0;i<4;i++)if(m>>i&1)r[i]-=x;enumerate(k+1,n,r,p);}
 p[m]=0;
}
int main(){
 for(int m=1;m<16;m++)if(pop(m)>1)nonsingle.push_back(m);
 sort(nonsingle.begin(),nonsingle.end(),[](int a,int b){return pop(a)>pop(b)||(pop(a)==pop(b)&&a<b);});
 for(int a=2;a<=5;a++)for(int b=a;b<=5;b++)for(int c=b;c<=5;c++){A4 n={a,b,c,5};if(a*b*c*5<289)continue;M p{};enumerate(0,n,n,p);}
 for(auto& [n,s]:report){for(int i:n)cout<<i;cout<<" masks="<<s.masks<<" size_ok="<<s.size_ok<<" cap_ok="<<s.cap_ok<<" exact="<<s.tested<<" bad="<<s.bad<<"\n";}
 cout<<"best="<<globalBest<<" tied labeled patterns="<<winners.size()<<"\n";
 for(auto& [n,p]:winners){for(int i:n)cout<<i;cout<<" : ";for(int m=1;m<16;m++)if(p[m])cout<<m<<"="<<p[m]<<" ";cout<<" card="<<formula(p,n)<<" support="<<accumulate(p.begin(),p.end(),0)<<"\n";}
 assert(globalBest==316&&winners.size()==3);
}
