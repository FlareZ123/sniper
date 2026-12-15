// Rank-nine anchored completion using the rank-eight generator.
#define main rank8_main
#include "C6Anchor137.cpp"
#undef main

struct Candidate {int a,b,L;};
struct Completion {
 uint64_t parents=0, alreadySat=0, viable=0, trials=0, passed=0, missingChecks=0;
 int best=0;
 int N=30;
 void record(Graph &g,int n){trials++;if(!sat(g,n))return;passed++;Mask l=maxLeaves(g,n);int total=n+pop(l);if(total>best){best=total;cout<<"BEST9 ";emit(g,n,l);}if(total>=26){cout<<"IMPROVING9 ";emit(g,n,l);}}
 // Cached exact simple-path endpoint masks; zero-length paths included.
 struct Paths {
  const Graph &g;array<array<Mask,6>,MAXN> P{};array<unsigned,MAXN> known{};
  Mask get(int u,int r){if(!r)return bit(u);if(!(known[u]&(1u<<r))){P[u][r]=endpoints(g,u,bit(u),r);known[u]|=1u<<r;}return P[u][r];}
 };
 // Check the necessary endpoint-factorization condition for a missing pair.
 static bool possible(Paths &p,int u,int v,const Candidate&c){
  if(c.L==1&&((u==c.a&&v==c.b)||(u==c.b&&v==c.a)))return true;
  int t=5-c.L;for(int r=0;r<=t;r++){Mask A=p.get(u,r),B=p.get(v,t-r);if(((A&bit(c.a))&&(B&bit(c.b)))||((A&bit(c.b))&&(B&bit(c.a))))return true;}return false;
 }
 // Enumerate candidates for the first missing pair directly from the masks.
 void first(Paths&p,int u,int v,int n,const array<int,MAXN>&d,vector<Candidate>&out){
  const Mask forbidden=bit(6)|bit(7)|bit(8);
  for(int L=1;L<=5&&n+L-1<=N;L++){
   Graph possible{};
   if(L==1&&!pure(u)&&!pure(v)){possible[u]|=bit(v);possible[v]|=bit(u);}
   for(int r=0;r<=5-L;r++){
    Mask A=p.get(u,r)&~forbidden,B=p.get(v,5-L-r)&~forbidden;
    while(A){int a=low(A);A&=A-1;possible[a]|=B;}
    while(B){int b=low(B);B&=B-1;possible[b]|=p.get(u,r)&~forbidden;}
   }
   for(int a=0;a<n;a++)if(!pure(a)){
    Mask B=possible[a]&~((bit(a)<<1)-1)&~forbidden;
    if(L==1)B&=~p.g[a];
    B&=~p.get(a,6-L);
    while(B){int b=low(B);B&=B-1;bool ok=true;for(int i=1;i<L;i++)if(min(d[a]+i,d[b]+L-i)>3){ok=false;break;}if(ok)out.push_back({a,b,L});}
   }
  }
 }
 void finish(Graph &g,int n){
  parents++;Paths p{g};Mask all=bit(n)-1;vector<Candidate>cand;bool found=false;
  auto d=depths(g,n);
  // Anchor interior pairs first, then all other pairs. Process each unordered
  // pair only once. The existing graph is C6-free, so only missing nonedges matter.
  for(int i=0;i<n;i++){
   int u=(i+6)%n;Mask missing=(all&~(g[u]|bit(u)|p.get(u,5)));
   // Pair ordering is by i, not by the vertex label.
   while(missing){int v=low(missing);missing&=missing-1;if((v+n-6)%n<=i)continue;missingChecks++;
    if(!found){found=true;first(p,u,v,n,d,cand);}else{
     size_t w=0;for(auto c:cand)if(possible(p,u,v,c))cand[w++]=c;cand.resize(w);
    }
    if(cand.empty())return;
   }
  }
  if(!found){alreadySat++;viable++;extend(g,n,N,[&](Graph &h,int k){record(h,k);});return;}
  viable++;
  for(auto c:cand){int x=c.a,t=c.L-1;for(int z=n;z<n+t;z++){add(g,x,z);x=z;}add(g,x,c.b);record(g,n+t);del(g,x,c.b);for(int z=n+t-1;z>=n;z--)del(g,z==n?c.a:z-1,z);}
 }
};
int main(int argc,char**argv){int part=argc>1?atoi(argv[1]):0,parts=argc>2?atoi(argv[2]):1;int stage=argc>3?atoi(argv[3]):4;assert(part>=0&&part<parts&&stage>=1&&stage<=4);int N=3*(5+stage)+3; // stage 4 gives rank nine, cap 30
 Graph b=base();unordered_set<string>prev{canon(b,9)};
 // Build canonical graphs through stage-1. Last two additions are traversed
 // without canonicalization; repeated presentations are allowed.
 for(int q=1;q<stage;q++){
  unordered_set<string>next;uint64_t attempts=0;
  for(const auto&s:prev){int n=static_cast<unsigned char>(s[0]);Graph g=decode(s);extend(g,n,N,[&](Graph &h,int k){attempts++;next.insert(canon(h,k));});}
  cout<<"LEVEL q="<<q<<" parent="<<prev.size()<<" unique="<<next.size()<<" attempts="<<attempts<<'\n';cout.flush();prev=move(next);
 }
 vector<string>ordered(prev.begin(),prev.end());sort(ordered.begin(),ordered.end());size_t i=0;Completion search;search.N=N;
 for(const auto&s:ordered){size_t idx=i++;if(idx%parts!=size_t(part))continue;int n=static_cast<unsigned char>(s[0]);Graph g=decode(s);extend(g,n,N,[&](Graph &h,int k){search.finish(h,k);});if((idx/parts)%10000==0)cerr<<"progress9 part="<<part<<" idx="<<idx<<'/'<<ordered.size()<<" parents="<<search.parents<<" viable="<<search.viable<<" trials="<<search.trials<<" best="<<search.best<<'\n';}
 cout<<"SUMMARY9 stage="<<stage<<" part="<<part<<" parts="<<parts<<" parent_keys="<<prev.size()<<" parents="<<search.parents<<" alreadySat="<<search.alreadySat<<" viable="<<search.viable<<" trials="<<search.trials<<" sat="<<search.passed<<" missingChecks="<<search.missingChecks<<" best="<<search.best<<'\n';
}
