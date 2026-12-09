// Exhaustive bounded-context search for one prime-five node.
// Reuses the exact R arithmetic and MW4 minimum-residue library from Agent 19.
#define main mw4_rooted_agent19_main
#include "golden-mw4-rooted-agent19.cpp"
#undef main

struct Aff { R a,b; bool operator==(Aff const&o)const{return a==o.a&&b==o.b;} };
struct AffHash { size_t operator()(Aff const&x)const{return Hash{}(x.a)^mix((U)Hash{}(x.b)+0x9e3779b97f4a7c15ULL);} };
struct MR2 { R r; uint32_t m,rank; };
struct Q5 { string name; int adj[5]{}; vector<int> cliques; vector<array<int,5>> aut; };

vector<MR2> flayers[15];
vector<Aff> localCtx[13], ctx[13];
vector<uint8_t> q5FieldMin(MOD,255);
uint32_t fy[5], ranks5[5];
R ry[5];
uint64_t q5Total[4]{},q5FieldHits[4]{};
uint64_t ctxFieldReject[13]{},ctxNondiv[13]{},ctxBoundReject[13]{},ctxDivisible[13]{};
uint64_t exactEvaluations=0,exactMatches=0;
unordered_map<R,pair<int,Aff>,Hash> targets;
unordered_map<uint32_t,vector<R>> targetByField;

uint32_t addm2(uint32_t a,uint32_t b){uint32_t s=a+b;return s>=MOD?s-MOD:s;}
uint32_t mulm2(uint32_t a,uint32_t b){return U(a)*b%MOD;}

void buildFieldLayers(){
 for(int n=1;n<=cutoff;n++){uint32_t rank=0;for(R r:layer(n))flayers[n].push_back({r,eval(r),rank++});}
}

bool isModuleQ5(int adj[5],int mask){
 int k=__builtin_popcount((unsigned)mask);
 for(int v=0;v<5;v++)if(!(mask>>v&1)){
  int t=__builtin_popcount((unsigned)(adj[v]&mask));
  if(t!=0&&t!=k)return false;
 }
 return true;
}
bool isPrimeQ5(int adj[5]){
 for(int m=1;m<31;m++)if(__builtin_popcount((unsigned)m)>=2&&isModuleQ5(adj,m))return false;
 return true;
}
int canonicalCode(int adj[5]){
 array<int,5> p{0,1,2,3,4};int best=1024;
 do{int code=0,b=0;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++,b++)if(adj[p[i]]>>p[j]&1)code|=1<<b;best=min(best,code);}while(next_permutation(p.begin(),p.end()));
 return best;
}
Q5 makeQ(string name,vector<pair<int,int>> edges){
 Q5 q;q.name=name;
 for(auto [u,v]:edges){q.adj[u]|=1<<v;q.adj[v]|=1<<u;}
 for(int mask=1;mask<32;mask++){
  bool ok=true;for(int i=0;i<5&&ok;i++)if(mask>>i&1)if((mask&~(1<<i))&~q.adj[i])ok=false;
  if(ok){assert(__builtin_popcount((unsigned)mask)<=3);q.cliques.push_back(mask);}
 }
 array<int,5> p{0,1,2,3,4};
 do{bool ok=true;for(int i=0;i<5&&ok;i++)for(int j=0;j<5;j++)if(((q.adj[i]>>j)&1)!=((q.adj[p[i]]>>p[j])&1)){ok=false;break;}if(ok)q.aut.push_back(p);}while(next_permutation(p.begin(),p.end()));
 assert(isPrimeQ5(q.adj));
 return q;
}
vector<Q5> primeFive(){
 vector<Q5> q;
 q.push_back(makeQ("P5",{{0,1},{1,2},{2,3},{3,4}}));
 q.push_back(makeQ("C5",{{0,1},{1,2},{2,3},{3,4},{4,0}}));
 q.push_back(makeQ("bull",{{0,1},{1,2},{2,0},{0,3},{1,4}}));
 q.push_back(makeQ("coP5",{{0,2},{0,3},{0,4},{1,3},{1,4},{2,4}}));
 assert(q[0].aut.size()==2&&q[1].aut.size()==10&&q[2].aut.size()==2&&q[3].aut.size()==2);
 set<int> codes;for(auto const&x:q)codes.insert(canonicalCode(x.adj));
 set<int> allPrime;
 for(int code=0;code<1024;code++){
  int adj[5]{};int bit=0;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++,bit++)if(code>>bit&1){adj[i]|=1<<j;adj[j]|=1<<i;}
  if(isPrimeQ5(adj))allPrime.insert(canonicalCode(adj));
 }
 assert(codes==allPrime&&allPrime.size()==4);
 return q;
}

void buildLocalContexts(){
 for(int s=1;s<=12;s++){
  for(int j=1;j<=s;j++)for(R v:layer(j)){
   localCtx[s].push_back({ONE,v-ONE});
   localCtx[s].push_back({v,ZERO});
  }
  for(int j=1;j<=s-2;j++)for(int k=1;k<=s-j-1;k++){
   int l=s-j-k;
   for(R a:layer(j))for(R b:layer(k))for(R c:layer(l)){
    // P4 path A-B-C-D; a,b,c are the three sibling residues in path order.
    Aff q[4]={
      {a,b*(a+c-ONE)-a},                 // distinguished A
      {a+b-ONE,b*(c-ONE)},               // distinguished B
      {b+c-ONE,b*(a-ONE)},               // distinguished C
      {c,b*(a-ONE)+c*(b-ONE)}            // distinguished D
    };
    for(auto z:q){assert(!(z.a==ZERO));localCtx[s].push_back(z);}
   }
  }
 }
}
void buildContexts(){
 ctx[0].push_back({ONE,ZERO});
 unordered_map<Aff,int,AffHash> best;best.emplace(ctx[0][0],0);
 for(int s=1;s<=12;s++){
  unordered_map<Aff,int,AffHash> fresh;
  for(int j=1;j<=s;j++)for(auto const&l:localCtx[j])for(auto const&in:ctx[s-j]){
   Aff z{l.a*in.a,l.a*in.b+l.b};assert(!(z.a==ZERO));
   if(!best.count(z))fresh.emplace(z,s);
  }
  ctx[s].reserve(fresh.size());
  for(auto const&kv:fresh){best.emplace(kv.first,s);ctx[s].push_back(kv.first);}
 }
}

bool canonicalUnderAut(Q5 const&q){
 for(auto const&p:q.aut){
  for(int i=0;i<5;i++){
   uint32_t x=ranks5[p[i]],y=ranks5[i];
   if(x<y)return false;if(x>y)break;
  }
 }
 return true;
}
void q5FieldTuple(Q5 const&q,int qi,int total){
 if(!canonicalUnderAut(q))return;
 uint32_t z=1;for(int i=0;i<5;i++)z=addm2(z,fy[i]);
 for(int mask:q.cliques){
  int k=__builtin_popcount((unsigned)mask);if(k==1)continue;
  int i=__builtin_ctz((unsigned)mask),rest=mask&(mask-1),j=__builtin_ctz((unsigned)rest);
  uint32_t p=mulm2(fy[i],fy[j]);
  if(k==3){int r=__builtin_ctz((unsigned)(rest&(rest-1)));p=mulm2(p,fy[r]);}
  z=addm2(z,p);
 }
 if(q5FieldMin[z]>total)q5FieldMin[z]=(uint8_t)total;
 ++q5Total[qi];
}
void q5FieldRec(Q5 const&q,int qi,int i,int sum){
 if(i==5){q5FieldTuple(q,qi,sum);return;}
 int maxSize=18-sum-(4-i);
 for(int n=1;n<=maxSize;n++)for(auto const&a:flayers[n]){
  uint32_t rank=(uint32_t)start[n]+a.rank;bool ok=true;
  // Partial lexicographic canonicality for the nontrivial automorphisms.
  if((qi==0||qi==3)&&i==4&&rank<ranks5[0])ok=false;
  if((qi==0||qi==3)&&i==3&&ranks5[0]==ranks5[4]&&rank<ranks5[1])ok=false;
  if(qi==1&&i>0&&rank<ranks5[0])ok=false;
  if(qi==2&&i==1&&rank<ranks5[0])ok=false;
  if(qi==2&&i==4&&ranks5[0]==ranks5[1]&&rank<ranks5[3])ok=false;
  if(!ok)continue;
  ranks5[i]=rank;fy[i]=a.m? a.m-1:MOD-1;q5FieldRec(q,qi,i+1,sum+n);
 }
}

void collectTargets(){
 vector<uint32_t> invf(MOD);invf[1]=1;
 for(uint32_t j=2;j<MOD;j++)invf[j]=MOD-mulm2(MOD/j,invf[MOD%j]);
 for(int s=1;s<=12;s++)for(auto const&c:ctx[s]){
  int limit=min(18,26-s);uint32_t af=eval(c.a),bf=eval(c.b);
  if(af==0&&bf!=0){++ctxFieldReject[s];continue;}
  if(af!=0){uint32_t tf=mulm2(bf?MOD-bf:0,invf[af]);if(q5FieldMin[tf]>limit){++ctxFieldReject[s];continue;}}
  R target;
  if(!divide(R{-c.b.a,-c.b.b,-c.b.c,-c.b.d},c.a,target)){++ctxNondiv[s];continue;}
  assert(c.a*target==R{-c.b.a,-c.b.b,-c.b.c,-c.b.d});
  if(!bounded(target,limit)){++ctxBoundReject[s];continue;}
  ++ctxDivisible[s];auto it=targets.find(target);
  if(it==targets.end()||it->second.first<limit)targets[target]={limit,c};
 }
}
void buildTargetField(){for(auto const&kv:targets)targetByField[eval(kv.first)].push_back(kv.first);}
void q5ExactCandidate(Q5 const&q,int qi,int total){
 if(!canonicalUnderAut(q))return;
 uint32_t f=1;for(int i=0;i<5;i++)f=addm2(f,fy[i]);
 for(int mask:q.cliques){
  int k=__builtin_popcount((unsigned)mask);if(k==1)continue;
  int i=__builtin_ctz((unsigned)mask),rest=mask&(mask-1),j=__builtin_ctz((unsigned)rest);
  uint32_t p=mulm2(fy[i],fy[j]);
  if(k==3){int r=__builtin_ctz((unsigned)(rest&(rest-1)));p=mulm2(p,fy[r]);}
  f=addm2(f,p);
 }
 if(!targetByField.count(f))return;
 ++q5FieldHits[qi];++exactEvaluations;
 R z=ONE;for(int i=0;i<5;i++)z=z+ry[i];
 for(int mask:q.cliques){
  int k=__builtin_popcount((unsigned)mask);if(k==1)continue;
  int i=__builtin_ctz((unsigned)mask),rest=mask&(mask-1),j=__builtin_ctz((unsigned)rest);
  R p=ry[i]*ry[j];
  if(k==3){int r=__builtin_ctz((unsigned)(rest&(rest-1)));p=p*ry[r];}
  z=z+p;
 }
 auto it=targets.find(z);
 if(it!=targets.end()&&total<=it->second.first){++exactMatches;cerr<<"MATCH "<<q.name<<" h="<<total<<"\n";}
}
void q5ExactRec(Q5 const&q,int qi,int i,int sum){
 if(i==5){q5ExactCandidate(q,qi,sum);return;}
 int maxSize=18-sum-(4-i);
 for(int n=1;n<=maxSize;n++)for(auto const&a:flayers[n]){
  uint32_t rank=(uint32_t)start[n]+a.rank;bool ok=true;
  if((qi==0||qi==3)&&i==4&&rank<ranks5[0])ok=false;
  if((qi==0||qi==3)&&i==3&&ranks5[0]==ranks5[4]&&rank<ranks5[1])ok=false;
  if(qi==1&&i>0&&rank<ranks5[0])ok=false;
  if(qi==2&&i==1&&rank<ranks5[0])ok=false;
  if(qi==2&&i==4&&ranks5[0]==ranks5[1]&&rank<ranks5[3])ok=false;
  if(!ok)continue;
  ranks5[i]=rank;fy[i]=a.m? a.m-1:MOD-1;ry[i]=a.r-ONE;q5ExactRec(q,qi,i+1,sum+n);
 }
}

int main(){
 cutoff=14;bounds();library();buildFieldLayers();auto qs=primeFive();
 for(uint32_t j=2;U(j)*j<=MOD;j++)assert(MOD%j);
 uint32_t x2=mulm2(X,X),x4=mulm2(x2,x2);
 assert(addm2(addm2(x4,mulm2(3,x2)),1)==0);
 for(int i=0;i<1000;i++){
  R a=R(lib[(size_t)i*7919%lib.size()]),b=R(lib[(size_t)i*104729%lib.size()]);
  assert(eval(a+b)==addm2(eval(a),eval(b)));
  assert(eval(a*b)==mulm2(eval(a),eval(b)));
 }
 auto p4check=[](R A,R B,R C,R D){R ya=A-ONE,yb=B-ONE,yc=C-ONE,yd=D-ONE;return ONE+ya+yb+yc+yd+ya*yb+yb*yc+yc*yd;};
 for(int i=0;i<1000;i++){
  R A=R(lib[(size_t)i*17%lib.size()]),B=R(lib[(size_t)i*29%lib.size()]),C=R(lib[(size_t)i*43%lib.size()]),D=R(lib[(size_t)i*61%lib.size()]);
  R p=p4check(A,B,C,D);
  assert(p==B*A+C*(B+D-ONE)-B);
  assert(p==(A+C-ONE)*B+C*(D-ONE));
  assert(p==(B+D-ONE)*C+B*(A-ONE));
  assert(p==C*D+B*(A-ONE)+C*(B-ONE));
 }
 for(int qi=0;qi<4;qi++)q5FieldRec(qs[qi],qi,0,0);
 size_t fieldCount=0;for(auto v:q5FieldMin)if(v!=255)++fieldCount;
 buildLocalContexts();buildContexts();collectTargets();buildTargetField();
 for(int qi=0;qi<4;qi++)q5ExactRec(qs[qi],qi,0,0);
 size_t contextCount=0;for(int s=1;s<=12;s++)contextCount+=ctx[s].size();
 cout<<"V14 total="<<lib.size()<<"\n";
 for(int n=1;n<=14;n++)cout<<"V"<<n<<"="<<stop[n]-start[n]<<"\n";
 cout<<"Q5 field values through 18="<<fieldCount<<"\n";
 for(int i=0;i<4;i++)cout<<"Q5 tuples "<<qs[i].name<<"="<<q5Total[i]<<" field_hits="<<q5FieldHits[i]<<"\n";
 cout<<"contexts through 12="<<contextCount<<"\n";
 for(int s=1;s<=12;s++)cout<<"context cost "<<s<<" count="<<ctx[s].size()<<" field_reject="<<ctxFieldReject[s]<<" nondiv="<<ctxNondiv[s]<<" bound_reject="<<ctxBoundReject[s]<<" divisible="<<ctxDivisible[s]<<"\n";
 cout<<"exact targets="<<targets.size()<<" distinct target fields="<<targetByField.size()<<" exact evaluations="<<exactEvaluations<<" matches="<<exactMatches<<"\n";
 assert(exactMatches==0);
}
