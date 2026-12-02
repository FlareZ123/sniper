#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <random>
#include <utility>
#include <vector>
using namespace std;
using U=uint64_t;
struct Pattern {int g,mask;vector<pair<int,int>> misses,holes;};
struct Row {int guards;vector<int> miss;};
struct Graph {
 int k,n;vector<U> N;
 Graph(int K,int N0):k(K),n(N0),N(N0){assert(n<63);for(int i=0;i<n;++i)N[i]=U(1)<<i;}
 void edge(int a,int b){N[a]|=U(1)<<b;N[b]|=U(1)<<a;}
 bool adj(int a,int b)const{return (N[a]>>b)&1;}
 int pv(int i,int v)const{return k+2*i+v;}
 bool unique() const {
   U full=(U(1)<<n)-1,D=(U(1)<<k)-1;
   auto f=[&](auto&& self,int start,int left,U sel,U cov)->bool {
     if(left==0)return sel==D||cov!=full;
     for(int i=start;i<=n-left;++i)
       if(!self(self,i+1,left-1,sel|(U(1)<<i),cov|N[i]))return false;
     return true;
   };
   return f(f,0,k,0,0);
 }
};
Graph build(int k,const vector<Pattern>& ps,const vector<Row>& hs={}) {
 int r=hs.size();for(auto&p:ps)r+=p.misses.size();
 Graph G(k,3*k+r);
 for(int i=0;i<k;++i)for(int a=0;a<2;++a)G.edge(i,G.pv(i,a));
 int z=3*k,at=0;vector<pair<int,int>> holes;
 for(int i=0;i<k;++i)for(int j=i+1;j<k;++j){
   auto&p=ps[at++];
   if(p.g)G.edge(i,j);
   for(int a=0;a<2;++a)for(int b=0;b<2;++b)if(p.mask>>(2*a+b)&1)G.edge(G.pv(i,a),G.pv(j,b));
   int start=z;
   for(auto [a,b]:p.misses){
     G.edge(z,i);G.edge(z,j);
     for(int t=0;t<k;++t)for(int u=0;u<2;++u)
       if((t!=i||!(a>>u&1))&&(t!=j||!(b>>u&1)))G.edge(z,G.pv(t,u));
     ++z;
   }
   for(auto [a,b]:p.holes)holes.push_back({start+a,start+b});
 }
 for(auto&h:hs){
   for(int i=0;i<k;++i){
     if(h.guards>>i&1)G.edge(z,i);
     for(int a=0;a<2;++a)if(!(h.miss[i]>>a&1))G.edge(z,G.pv(i,a));
   }
   ++z;
 }
 for(int a=3*k;a<G.n;++a)for(int b=a+1;b<G.n;++b)
   if(find(holes.begin(),holes.end(),pair<int,int>{a,b})==holes.end())G.edge(a,b);
 return G;
}
int pc(int x){return __builtin_popcount((unsigned)x);}
bool local_prediction(const Pattern&p){
 int m=pc(p.mask),s=0;for(auto[a,b]:p.misses)s+=pc(a)+pc(b)-2;
 if(!p.holes.empty())return false;
 if(p.g&&m==1&&s==0){
   for(auto[a,b]:p.misses)if(p.mask>>(2*__builtin_ctz((unsigned)a)+__builtin_ctz((unsigned)b))&1)return false;
   for(auto[a,b]:p.misses)for(auto[c,d]:p.misses)if(a!=c&&b!=d)return false;
   return true;
 }
 if(!p.g&&m==2&&s==0){
   if(p.mask==6||p.mask==9)return false;
   for(auto[a,b]:p.misses)if(p.mask>>(2*__builtin_ctz((unsigned)a)+__builtin_ctz((unsigned)b))&1)return false;
   return true;
 }
 if(!p.g&&m==4&&s==2)return p.misses==vector<pair<int,int>>{{3,3}};
 if(p.g&&m==2&&s==1&&(p.mask==6||p.mask==9)){
   pair<int,int>special={0,0},regular={0,0};
   for(auto[a,b]:p.misses){
     if(pc(a)+pc(b)==3)special={a,b};
     else if(pc(a)+pc(b)==2){
       if(regular.first&&regular!=pair<int,int>{a,b})return false;
       regular={a,b};
       if(p.mask>>(2*__builtin_ctz((unsigned)a)+__builtin_ctz((unsigned)b))&1)return false;
     }else return false;
   }
   if(!regular.first||!special.first)return false;
   return special.first==3?special.second!=regular.second:special.first!=regular.first;
 }
 return false;
}
vector<Pattern> local_patterns(long long&count){
 vector<Pattern> result;
 for(int g=0;g<2;++g)for(int mask=0;mask<16;++mask){
   int slack=3-(4-pc(mask))-(1-g);
   if(slack<0)continue;
   vector<pair<int,int>> options;
   for(int a=1;a<4;++a)for(int b=1;b<4;++b)options.push_back({a,b});
   for(int c=0;c<=4;++c){
     vector<pair<int,int>> pairs;for(int a=0;a<c;++a)for(int b=a+1;b<c;++b)pairs.push_back({a,b});
     Pattern p{g,mask,{},{}};
     auto rec=[&](auto&&self,int start,int remaining,int s)->void{
       if(s>slack)return;
       if(remaining==0){
         int l=slack-s;
         for(int z=0;z<(1<<(int)pairs.size());++z)if(pc(z)==l){
           p.holes.clear();
           for(int i=0;i<(int)pairs.size();++i)if(z>>i&1)p.holes.push_back(pairs[i]);
           bool actual=build(2,{p}).unique(),pred=local_prediction(p);
           ++count;assert(actual==pred);
           if(actual)result.push_back(p);
         }
         return;
       }
       for(int i=start;i<(int)options.size();++i){
         auto [a,b]=options[i];p.misses.push_back({a,b});self(self,i,remaining-1,s+pc(a)+pc(b)-2);p.misses.pop_back();
       }
     };
     rec(rec,0,c,0);
   }
 }
 return result;
}
bool prediction(const Graph&G){
 int k=G.k;vector<int>I,K,deg(k),target(k,-1),indeg(k);
 vector<vector<int>> arc(k,vector<int>(k,-1));
 vector<vector<int>> labs(k,vector<int>(k,-1));
 for(int i=0;i<k;++i)for(int j=i+1;j<k;++j)if(G.adj(i,j)){++deg[i];++deg[j];}
 for(int i=0;i<k;++i)(deg[i]?K:I).push_back(i);
 for(int i=0;i<k;++i)for(int j=i+1;j<k;++j){
   int mask=0;
   for(int a=0;a<2;++a)for(int b=0;b<2;++b)if(G.adj(G.pv(i,a),G.pv(j,b)))mask|=1<<(2*a+b);
   if(deg[i]&&deg[j]){
     if(!G.adj(i,j)||pc(mask)!=1)return false;
     int z=__builtin_ctz((unsigned)mask);labs[i][j]=z/2;labs[j][i]=z%2;
   }else{
     if(G.adj(i,j)||pc(mask)!=2||mask==6||mask==9)return false;
     int src,dst,t;
     if(mask==5||mask==10){src=i;dst=j;t=(mask==10);}
     else {src=j;dst=i;t=(mask==12);}
     if(deg[src])return false;
     arc[src][dst]=t;
     if(!deg[dst])++indeg[dst];
     if(target[dst]>=0&&target[dst]!=t)return false;
     target[dst]=t;
   }
 }
 sort(I.begin(),I.end(),[&](int a,int b){return indeg[a]<indeg[b];});
 for(int a=0;a<(int)I.size();++a)for(int b=a+1;b<(int)I.size();++b)if(arc[I[a]][I[b]]<0)return false;
 int mixed=0;
 for(int i:K){
   int seen=0;for(int j:K)if(i!=j)seen|=1<<labs[i][j];
   if(!I.empty()){
     if(target[i]<0||seen!=(1<<target[i]))return false;
   }else if(seen==3)++mixed;
 }
 if(mixed>1)return false;
 vector<vector<int>> rows;
 for(int w=3*k;w<G.n;++w){
   for(int z=w+1;z<G.n;++z)if(!G.adj(w,z))return false;
   vector<int> row(k,-1);U missing=0;int b=0;
   for(int i=0;i<k;++i){
     for(int v:{i,G.pv(i,0),G.pv(i,1)})if(!G.adj(w,v)){
       if(row[i]>=0)return false;row[i]=v;missing|=U(1)<<v;
     }
     if(row[i]<0||(deg[i]&&row[i]==i))return false;
     b+=(row[i]!=i);
   }
   if(b<2)return false;
   for(int v=k;v<3*k;++v)if(__builtin_popcountll(G.N[v]&missing)>1)return false;
   for(auto&r:rows){int d=0;for(int i=0;i<k;++i)d+=(r[i]!=row[i]);if(d>1)return false;}
   rows.push_back(row);
 }
 return true;
}
int main(){
 long long local=0,all3=0,yes3=0,high3=0,yhigh3=0,randoms=0,yrandom=0;
 auto all=local_patterns(local);
 vector<Pattern> small,one;
 for(auto&p:all){if(p.misses.size()<=2)small.push_back(p);if(p.misses.size()<=1)one.push_back(p);}
 auto verify=[&](const Graph&g,long long&count,long long&yes){
   bool a=g.unique(),b=prediction(g);++count;yes+=a;
   if(a!=b){cerr<<"MISMATCH k="<<g.k<<" n="<<g.n<<" actual="<<a<<" pred="<<b<<"\n";for(auto x:g.N)cerr<<x<<" ";cerr<<"\n";abort();}
 };
 for(auto&a:small)for(auto&b:small)for(auto&c:small)verify(build(3,{a,b,c}),all3,yes3);
 vector<Row> highs;for(int mask=0;mask<8;++mask){Row r{7,{}};for(int i=0;i<3;++i)r.miss.push_back(1<<(mask>>i&1));highs.push_back(r);}
 for(auto&a:one)for(auto&b:one)for(auto&c:one){
   for(int i=0;i<8;++i)for(int j=i;j<8;++j){
     verify(build(3,{a,b,c},{highs[i],highs[j]}),high3,yhigh3);
     if(i==j)verify(build(3,{a,b,c},{highs[i]}),high3,yhigh3);
   }
 }
 mt19937 gen(301806);
 for(int trial=0;trial<20000;++trial){
   int k=4+(trial%2);vector<Pattern>ps;
   for(int i=0;i<k*(k-1)/2;++i)ps.push_back(small[gen()%small.size()]);
   vector<Row>hs;
   int nr=gen()%4;
   for(int j=0;j<nr;++j){int g=0;while(pc(g)<3)g=gen()%(1<<k);Row r{g,{}};for(int i=0;i<k;++i)r.miss.push_back((g>>i&1)?1<<(gen()%2):0);hs.push_back(r);}
   verify(build(k,ps,hs),randoms,yrandom);
 }
 cout<<"PASS local="<<local<<" valid_local="<<all.size()<<" k3="<<all3<<" unique="<<yes3<<" k3_high="<<high3<<" unique_high="<<yhigh3<<" random="<<randoms<<" unique_random="<<yrandom<<"\n";
}
