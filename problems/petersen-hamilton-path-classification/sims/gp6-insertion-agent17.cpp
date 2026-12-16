// Generalized Petersen exact strip insertion, 16 labels encoded as nibbles (self=absent).
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <iterator>
#include <unordered_map>
#include <vector>
using namespace std; using U=uint64_t;using Set=vector<U>;
int k=6,p=7,m=16; U empty_state;
int rawmate(U s,int i){return int((s>>(4*i))&15);}
int mate(U s,int i){int j=rawmate(s,i);return j==i?-1:j;}
void link(U &s,int i,int j){assert(i!=j && mate(s,i)<0&&mate(s,j)<0);s=(s&~((U(15)<<(4*i))|(U(15)<<(4*j))))|(U(j)<<(4*i))|(U(i)<<(4*j));}
struct DSU{int a[20];DSU(){for(int i=0;i<20;i++)a[i]=i;}int find(int x){while(a[x]!=x)x=a[x]=a[a[x]];return x;}void un(int x,int y){a[find(x)]=find(y);}};
struct Next {U a[2];uint8_t size;};
unordered_map<U,Next> cache[6];
const Next &one(U s,int mark){auto it=cache[mark].find(s);if(it!=cache[mark].end())return it->second;Next ans{};
 int eu=(mark==1?2*p:mark==3?2*p+1:mark==5?2*p:-1);
 int ev=(mark==2?2*p:mark==4?2*p+1:mark==5?2*p+1:-1);
 int du=2-(eu>=0),dv=2-(ev>=0),iu=mate(s,p)>=0,iv=mate(s,p+1)>=0;
 for(int sp=0;sp<2;sp++){int ou=du-iu-sp,ov=dv-iv-sp;if(ou<0||ou>1||ov<0||ov>1)continue;
 int nu=m,nv=m+1,uu=m+2,vv=m+3;
 DSU d;bool active[20]={};int newpos[20];fill(newpos,newpos+20,-1);
 for(int i=0;i<m;i++)if(mate(s,i)>=0){active[i]=true;d.un(i,mate(s,i));if(i<p||i>=2*p)newpos[i]=i;else if(i>p+1)newpos[i]=i-1;}
 active[uu]=active[vv]=true;
 if(iu)d.un(p,uu);if(iv)d.un(p+1,vv);
 if(ou){active[nu]=true;newpos[nu]=p;d.un(nu,uu);}
 if(ov){active[nv]=true;newpos[nv]=2*p-1;d.un(nv,vv);}
 if(sp)d.un(uu,vv);
 if(eu>=0){assert(!active[eu]);active[eu]=true;newpos[eu]=eu;d.un(eu,uu);}
 if(ev>=0){assert(!active[ev]);active[ev]=true;newpos[ev]=ev;d.un(ev,vv);}
 int cnt[20]={},first[20];bool comp[20]={};U t=empty_state;bool bad=false;
 for(int i=0;i<m+4;i++)if(active[i]){int r=d.find(i);comp[r]=true;if(newpos[i]>=0){int c=cnt[r]++;if(c==0)first[r]=newpos[i];else if(c==1)link(t,first[r],newpos[i]);else bad=true;}}
 for(int i=0;i<m+4;i++)if(comp[i]&&cnt[i]!=2)bad=true;
 if(!bad)ans.a[ans.size++]=t;}
 return cache[mark].emplace(s,ans).first->second;
}
Set step(const Set &S,int mark){Set T;T.reserve(S.size()*2);for(U s:S){auto &a=one(s,mark);for(int i=0;i<a.size;i++)T.push_back(a.a[i]);}sort(T.begin(),T.end());T.erase(unique(T.begin(),T.end()),T.end());return T;}
Set initial(){Set S;for(int mask=0;mask<(1<<p);mask++){U s=empty_state;for(int j=0;j<p;j++)if(mask>>j&1)link(s,j,p+j);S.push_back(s);}sort(S.begin(),S.end());return S;}
bool accept(U s){for(int j=0;j<p;j++)if((mate(s,j)>=0)!=(mate(s,p+j)>=0))return false;if(mate(s,2*p)<0||mate(s,2*p+1)<0)return false;bool vis[20]={};int x=2*p;vis[x]=true;for(int z=0;z<m;z++){x=mate(s,x);assert(x>=0);if(vis[x])return false;vis[x]=true;if(x==2*p+1){for(int j=0;j<m;j++)if(mate(s,j)>=0&&!vis[j])return false;return true;}if(x>=2*p)return false;x=(x<p?x+p:x-p);if(vis[x])return false;vis[x]=true;}return false;}
bool yes(const Set&S){for(U s:S)if(accept(s))return true;return false;}
int mask(U s){int r=0;for(int j=0;j<p;j++)if(mate(s,p+j)>=0)r|=1<<j;return r;}
vector<bool> pump;
Set subset(const Set&S){Set T;for(U s:S)if(pump[mask(s)])T.push_back(s);return T;}
Set uni(const Set&A,const Set&B){Set T;set_union(A.begin(),A.end(),B.begin(),B.end(),back_inserter(T));return T;}
void extend(Set&A,Set&P){A=step(A,0);P=uni(step(P,0),subset(A));}
int main(int argc,char**argv){
 int Q=argc>1?atoi(argv[1]):12,L=argc>2?atoi(argv[2]):13;
 if(argc>3)k=atoi(argv[3]);p=k+1;m=2*p+2;assert(k<=6&&k>=1&&Q>0&&L>=2*k+1);
 empty_state=0;for(int i=0;i<m;i++)empty_state|=U(i)<<(4*i);
 Set S=initial(),T=S;
 for(int j=0;j<Q;j++){T=step(T,0);cerr<<"pump "<<j+1<<" states "<<T.size()<<"\n";}
 pump.assign(1<<p,false);int pc=0;for(U s:S)if(binary_search(T.begin(),T.end(),s)){pump[mask(s)]=true;pc++;}
 cout<<"PUMPABLE "<<pc<<" masks:";for(int i=0;i<(1<<p);i++)if(pump[i])cout<<" "<<i;cout<<endl;
 if(argc>7){
  int a=atoi(argv[4]),b=atoi(argv[5]),x=atoi(argv[6]),y=atoi(argv[7]);
  Set A=step(S,a+1),P=subset(A);for(int i=0;i<x;i++)extend(A,P);
  Set B=step(x>=L?P:A,b+3),R=subset(B);for(int i=0;i<y;i++)extend(B,R);
  bool certified=yes(y>=L?R:B);A=step(S,a+1);for(int i=0;i<x;i++)A=step(A,0);B=step(A,b+3);for(int i=0;i<y;i++)B=step(B,0);
  cout<<"TARGET "<<x+y+2<<" "<<a<<" "<<b<<" "<<x+1<<" certified "<<certified<<" exact "<<yes(B)<<endl;return 0;
 }
 const int MAX=L+Q-1;
 int passed=0,failed=0,shortfail=0,longfail=0;
 auto report=[&](int a,int b,int x,int y,bool yes){int n=x+y+2;bool bip=(n%2==0&&k%2==1);bool required=!bip||((a+b+x+1)%2==1);if(x==-1){n=y+1;bip=(n%2==0&&k%2==1);required=true;}if(!required){if(yes){cerr<<"ERROR parity\n";exit(2);}return;}if(yes)passed++;else{failed++;bool lg=(x>=L||y>=L);if(lg)longfail++;else shortfail++;cout<<"MISS "<<n<<" "<<a<<" "<<b<<" "<<x+1<<" "<<x<<" "<<y<<" "<<lg<<endl;}};
 Set A=step(S,5),P=subset(A);for(int y=0;y<=MAX;y++){if(y+1>2*k)report(0,1,-1,y,yes(y>=L?P:A));if(y<MAX)extend(A,P);}
 for(int a=0;a<2;a++){
  A=step(S,a+1);P=subset(A);
  for(int x=0;x<=MAX;x++){
   cerr<<"first "<<a<<" x "<<x<<" states "<<A.size()<<" pump "<<P.size()<<"\n";
   for(int b=0;b<2;b++){
    // Reverse the arcs when endpoint types match. For distinct types, can swap endpoint order.
    if(a==1&&b==0)continue;
    Set B=step(x>=L?P:A,b+3),R=subset(B);
    for(int y=0;y<=MAX;y++){
     if(x+y+2>2*k && (a!=b||x<=y))report(a,b,x,y,yes(y>=L?R:B));
     if(y<MAX)extend(B,R);
    }
   }
   if(x<MAX)extend(A,P);
  }
 }
 cout<<"PASS "<<passed<<" FAIL "<<failed<<" SHORTFAIL "<<shortfail<<" LONGFAIL "<<longfail<<endl;
}
