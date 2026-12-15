// Guided exact rank-r extension search, with relaxed suffix reachability.
#include "C6Finish64.hpp"

// A connected core extension with rank increment 1 can be added as a path
// or lollipop. In the guided search, intermediate radius need not be three.
// A shortest-path forest in the FINAL graph bounds new vertices by six.
template<class F> void extendRelaxed(Graph &g,int n,int N,F&&fn){
 for(int u=0;u<n;u++)if(!pure(u)){
  array<Mask,6>P{};for(int k=1;k<=5;k++)P[k]=endpoints(g,u,bit(u),k);
  for(int v=u+1;v<n;v++)if(!pure(v)){
   for(int t=0;t<=6&&n+t<=N;t++){
    int L=t+1;if(!t&&(g[u]&bit(v)))continue;
    if(L<6&&(P[6-L]&bit(v)))continue;
    int x=u;for(int z=n;z<n+t;z++){add(g,x,z);x=z;}add(g,x,v);fn(g,n+t);del(g,x,v);for(int z=n+t-1;z>=n;z--)del(g,z==n?u:z-1,z);
   }
  }
  for(int s=0;s<=3;s++)for(int L=3;L<=7;L++){
   int t=s+L-1;if(t>6||n+t>N||L==6)continue;
   int x=u;for(int z=n;z<n+t;z++){add(g,x,z);x=z;}int v=s? n+s-1:u;add(g,x,v);fn(g,n+t);del(g,x,v);for(int z=n+t-1;z>=n;z--)del(g,z==n?u:z-1,z);
  }
 }
}
struct Guided {
 Completion final;
 int N=33,target=29;
 uint64_t nodes[8]{}, candidateCount[8]{}, satParents[8]{}, noCand[8]{};
 // Possible weighted future segments, considering C6-freeness against H.
 using Allowed=array<Graph,6>;
 Mask unionNeighbors(const Graph &a,Mask x){Mask z=0;while(x){int u=low(x);x&=x-1;z|=a[u];}return z;}
 vector<Candidate> directed(Completion::Paths &p,const Allowed&allowed,int n,int u,int v,int r){
  int K=min(r-1,4);array<array<Mask,5>,5> reach{};
  for(int k=0;k<=K;k++)reach[k][0]=bit(v);
  for(int k=0;k<=K;k++)for(int t=1;t<=4;t++){
   Mask z=unionNeighbors(p.g,reach[k][t-1]);
   if(k)for(int L=1;L<=t;L++)z|=unionNeighbors(allowed[L],reach[k-1][t-L]);
   reach[k][t]=z;
  }
  vector<Candidate>out;
  for(int L=1;L<=5&&n+L-1<=N;L++){
   Graph possible{};
   if(L==1&&(allowed[1][u]&bit(v))){possible[u]|=bit(v);possible[v]|=bit(u);}
   for(int s=0;s<=5-L;s++){
    Mask A=p.get(u,s),B=reach[K][5-L-s];
    while(A){int a=low(A);A&=A-1;Mask bset=B&allowed[L][a];possible[a]|=bset;while(bset){int b=low(bset);bset&=bset-1;possible[b]|=bit(a);}}
   }
   for(int a=0;a<n;a++){Mask B=possible[a]&~((bit(a)<<1)-1);while(B){int b=low(B);B&=B-1;out.push_back({a,b,L});}}
  }
  return out;
 }
 void go(Graph&g,int n,int r){
  nodes[r]++;
  if(r==1){final.finish(g,n);return;}
  Completion::Paths p{g};Mask all=bit(n)-1;int u=-1,v=-1;
  for(int i=0;i<n;i++){int w=(i+6)%n;Mask missing=all&~(g[w]|bit(w)|p.get(w,5));if(missing){u=w;v=low(missing);break;}}
  if(u<0){satParents[r]++;extendRelaxed(g,n,N,[&](Graph&h,int k){candidateCount[r]++;go(h,k,r-1);});return;}
  Allowed allowed{};Mask good=all&~(bit(6)|bit(7)|bit(8));
  for(int a=0;a<n;a++)if(good&bit(a))for(int L=1;L<=5;L++){
   allowed[L][a]=good&~(bit(a)|p.get(a,6-L));if(L==1)allowed[L][a]&=~g[a];
  }
  auto cand=directed(p,allowed,n,u,v,r),other=directed(p,allowed,n,v,u,r);
  if(other.size()<cand.size())cand=move(other);
  if(cand.empty()){noCand[r]++;return;}
  candidateCount[r]+=cand.size();
  for(auto c:cand){int x=c.a,t=c.L-1;for(int z=n;z<n+t;z++){add(g,x,z);x=z;}add(g,x,c.b);go(g,n+t,r-1);del(g,x,c.b);for(int z=n+t-1;z>=n;z--)del(g,z==n?c.a:z-1,z);}
 }
};
int main(int argc,char**argv){int part=argc>1?atoi(argv[1]):0,parts=argc>2?atoi(argv[2]):1,Q=argc>3?atoi(argv[3]):6,K=argc>4?atoi(argv[4]):3;assert(Q>=2&&Q<=8&&K>=0&&K<Q&&part>=0&&part<parts);int N=3*(4+Q)+3;assert(N<63);
 Graph b=base();unordered_set<string>prev{canon(b,9)};
 for(int q=1;q<=K;q++){
  unordered_set<string>next;uint64_t attempts=0;
  for(const auto&s:prev){int n=static_cast<unsigned char>(s[0]);Graph g=decode(s);extend(g,n,N,[&](Graph &h,int k){attempts++;next.insert(canon(h,k));});}
  cout<<"LEVEL q="<<q<<" parent="<<prev.size()<<" unique="<<next.size()<<" attempts="<<attempts<<'\n';cout.flush();prev=move(next);
 }
 vector<string>ordered(prev.begin(),prev.end());sort(ordered.begin(),ordered.end());size_t i=0;Guided search;search.N=N;search.final.N=N;search.target=3*(4+Q)-1;
 // Completion's witness output threshold is fixed at 26; for Q>5 this
 // prints some non-improving graphs. The actual maximum is authoritative.
 for(const auto&s:ordered){size_t idx=i++;if(idx%parts!=size_t(part))continue;int n=static_cast<unsigned char>(s[0]);Graph g=decode(s);search.go(g,n,Q-K);if((idx/parts)%1000==0)cerr<<"progressG part="<<part<<" idx="<<idx<<'/'<<ordered.size()<<" final parents="<<search.final.parents<<" trials="<<search.final.trials<<" best="<<search.final.best<<'\n';}
 cout<<"SUMMARYG Q="<<Q<<" K="<<K<<" part="<<part<<" parts="<<parts<<" parent_keys="<<prev.size()<<" final_parents="<<search.final.parents<<" viable="<<search.final.viable<<" trials="<<search.final.trials<<" sat="<<search.final.passed<<" best="<<search.final.best<<'\n';
 for(int r=Q-K;r>=1;r--)cout<<"R="<<r<<" nodes="<<search.nodes[r]<<" candidates="<<search.candidateCount[r]<<" satParents="<<search.satParents[r]<<" noCand="<<search.noCand[r]<<'\n';
}
