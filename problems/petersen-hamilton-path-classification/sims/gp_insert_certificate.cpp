// Exact finite insertion certificate, GP(n,k), k<=5.
// Build: g++ -O3 -std=c++17 gp_insert_certificate.cpp -o gp_insert
// Required runs: ./gp_insert 4 20 12 ; ./gp_insert 5 10 12
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <iterator>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint64_t;
using Set=vector<U>;
int k=4,p=5,m=12; // labels L[0,p), R[p,2p), E1,E2
int mate(U s,int i){return int((s>>(4*i))&15)-1;}
void link(U &s,int i,int j){
 assert(i!=j && mate(s,i)<0&&mate(s,j)<0);
 s|=(U(j+1)<<(4*i))|(U(i+1)<<(4*j));
}
struct DSU{
 int a[20];
 DSU(){for(int i=0;i<20;i++)a[i]=i;}
 int find(int x){while(a[x]!=x)x=a[x]=a[a[x]];return x;}
 void un(int x,int y){a[find(x)]=find(y);}
};
// mark=0 blank, 1 first endpoint U, 2 first V, 3 second U,
// 4 second V, 5 both U1 V2 in same column.
unordered_map<U,Set> cache[6];
const Set &one(U s,int mark){
 auto it=cache[mark].find(s);if(it!=cache[mark].end())return it->second;
 Set ans;
 int eu=(mark==1?2*p:mark==3?2*p+1:mark==5?2*p:-1);
 int ev=(mark==2?2*p:mark==4?2*p+1:mark==5?2*p+1:-1);
 int du=2-(eu>=0),dv=2-(ev>=0),iu=mate(s,p)>=0,iv=mate(s,p+1)>=0;
 for(int sp=0;sp<2;sp++){
  int ou=du-iu-sp,ov=dv-iv-sp;if(ou<0||ou>1||ov<0||ov>1)continue;
  // Temporary labels for outgoing ports and internal vertices.
  int nu=m,nv=m+1,uu=m+2,vv=m+3;
  DSU d;bool active[20]={};int newpos[20];fill(newpos,newpos+20,-1);
  for(int i=0;i<m;i++)if(mate(s,i)>=0){
   active[i]=true;d.un(i,mate(s,i));
   if(i<p||i>=2*p)newpos[i]=i;else if(i>p+1)newpos[i]=i-1;
  }
  active[uu]=active[vv]=true;
  if(iu)d.un(p,uu);if(iv)d.un(p+1,vv);
  if(ou){active[nu]=true;newpos[nu]=p;d.un(nu,uu);}
  if(ov){active[nv]=true;newpos[nv]=2*p-1;d.un(nv,vv);}
  if(sp)d.un(uu,vv);
  if(eu>=0){assert(!active[eu]);active[eu]=true;newpos[eu]=eu;d.un(eu,uu);}
  if(ev>=0){assert(!active[ev]);active[ev]=true;newpos[ev]=ev;d.un(ev,vv);}
  int cnt[20]={},first[20];bool comp[20]={};U t=0;bool bad=false;
  for(int i=0;i<m+4;i++)if(active[i]){
   int r=d.find(i);comp[r]=true;
   if(newpos[i]>=0){
    int c=cnt[r]++;
    if(c==0)first[r]=newpos[i];
    else if(c==1)link(t,first[r],newpos[i]);else bad=true;
   }
  }
  for(int i=0;i<m+4;i++)if(comp[i]&&cnt[i]!=2)bad=true;
  if(!bad)ans.push_back(t);
 }
 return cache[mark].emplace(s,move(ans)).first->second;
}
Set step(const Set &S,int mark){
 Set T;for(U s:S){auto &a=one(s,mark);T.insert(T.end(),a.begin(),a.end());}
 sort(T.begin(),T.end());T.erase(unique(T.begin(),T.end()),T.end());return T;
}
Set initial(){
 Set S;for(int mask=0;mask<(1<<p);mask++){
  U s=0;for(int j=0;j<p;j++)if(mask>>j&1)link(s,j,p+j);S.push_back(s);
 }
 sort(S.begin(),S.end());return S;
}
bool accept(U s){
 for(int j=0;j<p;j++)if((mate(s,j)>=0)!=(mate(s,p+j)>=0))return false;
 if(mate(s,2*p)<0||mate(s,2*p+1)<0)return false;
 bool vis[20]={};int x=2*p;vis[x]=true;
 for(int z=0;z<m;z++){
  x=mate(s,x);assert(x>=0);if(vis[x])return false;vis[x]=true;
  if(x==2*p+1){
   for(int j=0;j<m;j++)if(mate(s,j)>=0&&!vis[j])return false;
   return true;
  }
  if(x>=2*p)return false;x=(x<p?x+p:x-p);if(vis[x])return false;vis[x]=true;
 }
 return false;
}
bool yes(const Set&S){for(U s:S)if(accept(s))return true;return false;}
int mask(U s){int r=0;for(int j=0;j<p;j++)if(mate(s,p+j)>=0)r|=1<<j;return r;}
vector<bool> pump;
Set subset(const Set&S){Set T;for(U s:S)if(pump[mask(s)])T.push_back(s);return T;}
Set uni(const Set&A,const Set&B){Set T;set_union(A.begin(),A.end(),B.begin(),B.end(),back_inserter(T));return T;}
void extend(Set&A,Set&P){A=step(A,0);P=uni(step(P,0),subset(A));}
bool target(int n,int a,int b,int d){return !(n%2==0&&k%2==1)||((a+b+d)%2==1);}
int main(int argc,char**argv){
 if(argc>1)k=stoi(argv[1]);assert(k>=1&&k<=5);p=k+1;m=2*p+2;
 int Q=argc>2?stoi(argv[2]):20,L=argc>3?stoi(argv[3]):12;
 assert(Q%2==0&&L>=2*k+1);
 auto S=initial(),T=S;for(int i=0;i<Q;i++)T=step(T,0);
 pump.assign(1<<p,false);int pc=0;
 for(U s:S)if(binary_search(T.begin(),T.end(),s)){pump[mask(s)]=true;pc++;}
 cout<<"k="<<k<<" Q="<<Q<<" L="<<L<<" pumpable="<<pc<<" masks:";
 for(int i=0;i<(1<<p);i++)if(pump[i])cout<<" "<<i;cout<<endl;
 int fail=0,passed=0,exc=(k==4?12:k==5?11:-1),missing=0,MAX=L+Q-1;
 auto report=[&](int n,int a,int b,int d,bool ok){
  if(!ok){if(fail<40)cerr<<"FAIL n "<<n<<" type "<<a<<b<<" d "<<d<<" x "<<d-1<<" y "<<n-d-1<<endl;fail++;}
  else passed++;
 };
 auto A=step(S,5),P=subset(A);
 for(int y=0;y<=MAX;y++){
  int n=y+1;if(n>2*k){bool ok=yes(y>=L?P:A);
   if(n==exc){assert(ok==(k==4));if(!ok){missing++;cout<<"exception missing same column "<<n<<endl;}}
   else report(n,0,1,0,ok);
  }
  if(y<MAX)extend(A,P);
 }
 for(int a=0;a<2;a++){
  A=step(S,a+1);P=subset(A);
  for(int x=0;x<=MAX;x++){
   for(int b=0;b<2;b++){
    auto B=step(x>=L?P:A,b+3),R=subset(B);
    for(int y=0;y<=MAX;y++){
     int n=x+y+2,d=x+1;
     if(n>2*k){bool ok=yes(y>=L?R:B);
      if(n==exc){
       bool absent=(k==4?(a==0&&b==0&&d%2==0):
         (a==0&&b==0&&(d==1||d==4||d==7||d==10))||
         (a==1&&b==1&&(d==5||d==6)));
       assert(ok!=absent);
       if(!ok){missing++;cout<<"exception missing "<<n<<" "<<a<<b<<" "<<d<<endl;}
      }else if(target(n,a,b,d))report(n,a,b,d,ok);else assert(!ok);
     }
     if(y<MAX)extend(B,R);
    }
   }
   if(x<MAX)extend(A,P);
  }
  cerr<<"completed endpoint type "<<a<<" pass "<<passed<<" fail "<<fail<<endl;
 }
 cout<<"PASS COUNT "<<passed<<" FAIL COUNT "<<fail<<" EXCEPTION MISSING "<<missing<<endl;
 if(k==4&&Q==20&&L==12)assert(pc==25&&passed==3963&&missing==5);
 if(k==5&&Q==10&&L==12)assert(pc==26&&passed==1293&&missing==7);
 return fail!=0;
}
