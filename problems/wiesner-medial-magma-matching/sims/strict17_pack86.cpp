// Exact histogram relaxations for the remaining rank-one collapsing n=17 cases.
// g++ -O3 -march=native -std=c++17 strict17_pack86.cpp -o strict17_pack86
#include <bits/stdc++.h>
using namespace std;
using H=array<int,6>; using U=uint64_t;
int p,R;
int ov(const H&a,const H&b){int s=0;for(int z=0;z<p;z++)s+=min(a[z],b[z]);return s;}
int mask(const H&h){int s=0;for(int z=0;z<p;z++)if(h[z])s|=1<<z;return s;}
vector<H> comps(int N){vector<H> out;H h{};function<void(int,int)> rec=[&](int i,int s){if(i==p-1){h[i]=s;out.push_back(h);return;}for(int x=0;x<=s;x++){h[i]=x;rec(i+1,s-x);}};rec(0,N);return out;}
struct Bits{
 vector<U>a;Bits(int n=0):a((n+63)/64){}
 void set(int i){a[i>>6]|=1ull<<(i&63);}void clr(int i){a[i>>6]&=~(1ull<<(i&63));}
 bool get(int i)const{return a[i>>6]>>(i&63)&1;}
 int first()const{for(int j=0;j<(int)a.size();j++)if(a[j])return 64*j+__builtin_ctzll(a[j]);return -1;}
 int count()const{int s=0;for(U v:a)s+=__builtin_popcountll(v);return s;}
 void intersect(const Bits&b){for(int j=0;j<(int)a.size();j++)a[j]&=b.a[j];}
 void exclude(const Bits&b){for(int j=0;j<(int)a.size();j++)a[j]&=~b.a[j];}
};
// Greedy partition into independent classes. The prefix ending at color c has
// clique number at most c, independently of how classes were chosen.
void coloring(Bits rest,const vector<Bits>&g,vector<int>&order,vector<int>&bounds){
 int c=0;while(rest.first()>=0){c++;Bits q=rest;for(int v=q.first();v>=0;v=q.first()){rest.clr(v);q.clr(v);q.exclude(g[v]);order.push_back(v);bounds.push_back(c);}}
}
vector<Bits> graph(const vector<H>&H0,int cap,bool positive){int N=H0.size();vector<Bits> g(N,Bits(N));for(int i=0;i<N;i++)for(int j=0;j<i;j++){int s=ov(H0[i],H0[j]);if(s<=cap&&(!positive||s>0))g[i].set(j),g[j].set(i);}return g;}
int simplex(int L,int target,bool positive){
 auto h=comps(L);sort(h.begin(),h.end(),[](H a,H b){int ma=*max_element(a.begin(),a.end()),mb=*max_element(b.begin(),b.end());return ma!=mb?ma>mb:a<b;});
 auto g=graph(h,R,positive);long long calls=0;int anchors=0;
 function<bool(Bits,int)> rec=[&](Bits P,int need){calls++;if(!need)return true;if(P.count()<need)return false;vector<int> o,c;coloring(P,g,o,c);for(int i=(int)o.size()-1;i>=0;i--){if(c[i]<need)return false;int v=o[i];Bits Q=P;Q.intersect(g[v]);if(rec(Q,need-1))return true;P.clr(v);}return false;};
 for(int i=0;i<(int)h.size();i++)if(is_sorted(h[i].begin(),h[i].begin()+p,greater<int>())){anchors++;if(rec(g[i],target-1)){cout<<"YES\n";return 1;}}
 cout<<"NO simplex p="<<p<<" L="<<L<<" R="<<R<<" need="<<target<<" positive="<<positive<<" N="<<h.size()<<" anchors="<<anchors<<" calls="<<calls<<"\n";return 0;
}
// All B-column supports are unmarked in both residual cases tested here.
vector<int> candidates(const vector<H>&mixed,const vector<H>&full,const vector<H>&domain){
 vector<int> supp;for(auto g:mixed)supp.push_back(mask(g));
 int req[64]={};for(int m=0;m<(1<<p);m++)for(int s:supp)if((s&m)==s)req[m]++;
 vector<int> crit;for(int m=1;m<(1<<p);m++)if(req[m]>0){bool skip=false;for(int i=0;i<p;i++)if((m>>i&1)&&req[m^(1<<i)]==req[m])skip=true;if(!skip)crit.push_back(m);}
 vector<int> out;
 for(int id=0;id<(int)domain.size();id++){const H&h=domain[id];bool ok=true;int s=mask(h);
  for(int i=0;i<(int)mixed.size();i++)if(!(s&supp[i])||ov(h,full[i])>R){ok=false;break;}if(!ok)continue;
  for(int m:crit){int t=0;for(int i=0;i<p;i++)if(m>>i&1)t+=h[i];if(t<req[m]){ok=false;break;}}
  if(ok)out.push_back(id);
 }
 return out;
}
struct Solver{
 int k,u;vector<H>A,B;vector<int> za,zb;vector<Bits>ga,gb,gba;array<Bits,6> haszero;
 long long nodesA=0,nodesB=0;
 Solver(int K,int U0,int L0,int L1):k(K),u(U0),A(comps(L0)),B(K?comps(L1):vector<H>{}){
  auto cmp=[](const H&a,const H&b){int x=__builtin_popcount(mask(a)),y=__builtin_popcount(mask(b));if(x!=y)return x>y;int q=*max_element(a.begin(),a.end()),r=*max_element(b.begin(),b.end());if(q!=r)return q>r;return a<b;};
  sort(A.begin(),A.end(),cmp);sort(B.begin(),B.end(),cmp);int na=A.size(),nb=B.size();za.resize(na);zb.resize(nb);
  ga=graph(A,R,true);gb=graph(B,R-k,false);gba.assign(nb,Bits(na));for(auto&v:haszero)v=Bits(na);
  for(int i=0;i<na;i++){za[i]=((1<<p)-1)^mask(A[i]);for(int j=0;j<p;j++)if(za[i]>>j&1)haszero[j].set(i);}
  for(int i=0;i<nb;i++){zb[i]=((1<<p)-1)^mask(B[i]);for(int j=0;j<na;j++){int s=ov(B[i],A[j]);if(s>0&&s<=R)gba[i].set(j);}}
 }
 bool consume(int z,H&cap){for(int j=0;j<p;j++)if((z>>j&1)&&cap[j]==0)return false;for(int j=0;j<p;j++)if(z>>j&1)cap[j]--;return true;}
 void restrictA(Bits&P,const H&cap){for(int j=0;j<p;j++)if(!cap[j])P.exclude(haszero[j]);}
 bool searchA(Bits P,int need,H cap){
  nodesA++;if(!need)return true;restrictA(P,cap);if(P.count()<need)return false;
  int zsum=accumulate(cap.begin(),cap.end(),0),zmin=0,cnt=0;
  for(int j=0;j<(int)P.a.size()&&cnt<need;j++){U w=P.a[j];while(w&&cnt<need){int i=j*64+__builtin_ctzll(w);zmin+=__builtin_popcount(za[i]);cnt++;w&=w-1;}}if(zmin>zsum)return false;
  vector<int>order,bounds;coloring(P,ga,order,bounds);
  for(int i=(int)order.size()-1;i>=0;i--){if(bounds[i]<need)return false;int v=order[i];H c=cap;if(consume(za[v],c)){Bits Q=P;Q.intersect(ga[v]);if(searchA(move(Q),need-1,c))return true;}P.clr(v);}return false;
 }
 bool searchB(Bits PA,vector<int> PB,int need,H cap){
  nodesB++;if(!need)return searchA(move(PA),u,cap);if((int)PB.size()<need)return false;
  for(int i=0;i<(int)PB.size();i++){if((int)PB.size()-i<need)break;int v=PB[i];H c=cap;if(!consume(zb[v],c))continue;Bits Q=PA;Q.intersect(gba[v]);restrictA(Q,c);if(Q.count()<u)continue;
   vector<int> V;for(int j=i+1;j<(int)PB.size();j++)if(gb[v].get(PB[j]))V.push_back(PB[j]);if((int)V.size()<need-1)continue;if(searchB(move(Q),move(V),need-1,c))return true;
  }return false;
 }
 bool solve(const vector<H>&mixed,const vector<H>&full,int mass){
  nodesA=nodesB=0;H cap{};for(int i=0;i<p;i++)cap[i]=mass-mixed[i][i];auto a=candidates(mixed,full,A);Bits PA(A.size());for(int i:a)PA.set(i);
  if(!k)return searchA(move(PA),u,cap);auto b=candidates(mixed,full,B);return searchB(move(PA),move(b),k,cap);
 }
};
int andcase(int m,int k,int budget){p=m-1;R=8;int a=17-m;Solver s(k,a-k,17,17-k);int N;cin>>N;int no=0,yes=0,skip=0;long long an=0,bn=0;
 for(int i=0;i<N;i++){H h{};for(int j=0;j<p;j++)cin>>h[j];vector<H> mixed(p+1);for(int j=0;j<p;j++)for(int l=0;l<p;l++)cin>>mixed[j][l];mixed[p]=h;int cost;cin>>cost;if(cost>budget){skip++;continue;}
  auto full=mixed;for(int j=0;j<p;j++)full[j][0]+=m;full[p][0]+=p;full[p][1]++;
  bool r=s.solve(mixed,full,a);an+=s.nodesA;bn+=s.nodesB;if(r)yes++;else no++;
 }
 cout<<"m="<<m<<" k="<<k<<" no="<<no<<" yes="<<yes<<" skip="<<skip<<" A="<<an<<" B="<<bn<<"\n";return yes?1:0;
}
int orcase(){p=5;R=8;Solver s(0,9,16,0);int count=0,no=0,yes=0;long long calls=0;while(true){vector<H> mixed(p);int mask0;if(!(cin>>mask0))break;
 for(int i=0;i<p;i++){int b=mask0;if(i)cin>>b;for(int j=0;j<p;j++)if(j!=i)mixed[i][j]=(b>>j)&1;mixed[i][i]=9-__builtin_popcount(b)+1;}
 for(int C=0;C<p;C++)for(int D=0;D<p;D++){if(C==D)continue;auto full=mixed;for(auto&g:full){g[C]+=5;g[D]+=2;}bool r=s.solve(mixed,full,9);calls+=s.nodesA;count++;if(r)yes++;else no++;}
 }cout<<"OR mixed support cases="<<count<<" no="<<no<<" yes="<<yes<<" calls="<<calls<<"\n";return yes?1:0;
}
int main(int argc,char**argv){string mode=argv[1];if(mode=="simplex"){p=atoi(argv[2]);int L=atoi(argv[3]);R=atoi(argv[4]);return simplex(L,atoi(argv[5]),atoi(argv[6]));}if(mode=="and")return andcase(atoi(argv[2]),atoi(argv[3]),atoi(argv[4]));if(mode=="or")return orcase();return 2;}
