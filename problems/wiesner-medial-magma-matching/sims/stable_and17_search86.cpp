#include <bits/stdc++.h>
using namespace std;
using H=array<int,6>;
int ov(const H&a,const H&b){int s=0;for(int i=0;i<6;i++)s+=min(a[i],b[i]);return s;}
int mask(const H&a){int s=0;for(int i=0;i<6;i++)if(a[i])s|=1<<i;return s;}
vector<H> comps(int N){vector<H> v;H a{};function<void(int,int)> rec=[&](int i,int n){if(i==5){a[i]=n;v.push_back(a);return;}for(int x=0;x<=n;x++){a[i]=x;rec(i+1,n-x);}};rec(0,N);return v;}
struct Case{H h;array<H,6> g;};
vector<int> candidates(const Case&x,const vector<H>&com,int a1,int k){
 array<H,6> full=x.g;for(auto&h:full)h[0]+=7;H bh=x.h;bh[0]+=6;
 vector<int> supp;for(auto&g:x.g)supp.push_back(mask(g));if(!a1)supp.push_back(mask(x.h));
 int req[64]={};for(int m=0;m<64;m++)for(int s:supp)if((s&m)==s)req[m]++;
 vector<int> crit;for(int m=1;m<64;m++)if(req[m]>0){bool skip=false;for(int i=0;i<6;i++)if((m>>i&1)&&req[m^(1<<i)]==req[m])skip=true;if(!skip)crit.push_back(m);}
 vector<int> ret;
 for(int id=0;id<(int)com.size();id++){const H&h=com[id];bool ok=true;int s=mask(h);if(ov(h,bh)>8-(a1?(k+1):0))continue;
  for(int i=0;i<6;i++)if(!(s&supp[i])||ov(h,full[i])>8){ok=false;break;}if(!ok)continue;
  if(!a1&&!(s&supp.back()))continue;
  for(int m:crit){int t=0;for(int i=0;i<6;i++)if(m>>i&1)t+=h[i];if(t<req[m]){ok=false;break;}}
  if(ok)ret.push_back(id);
 }
 return ret;
}
using U=uint64_t;
struct Bits{
 vector<U> a;
 Bits(int n=0):a((n+63)/64){}
 void set(int i){a[i>>6]|=1ull<<(i&63);}void clr(int i){a[i>>6]&=~(1ull<<(i&63));}
 bool get(int i)const{return a[i>>6]>>(i&63)&1;}
 int first()const{for(int j=0;j<(int)a.size();j++)if(a[j])return 64*j+__builtin_ctzll(a[j]);return -1;}
 int count()const{int s=0;for(U v:a)s+=__builtin_popcountll(v);return s;}
 bool any()const{for(U v:a)if(v)return true;return false;}
 void intersect(const Bits&b){for(int j=0;j<(int)a.size();j++)a[j]&=b.a[j];}
 void exclude(const Bits&b){for(int j=0;j<(int)a.size();j++)a[j]&=~b.a[j];}
};
struct Solver{
 int k,u;vector<H>A,B;vector<int> za,zb;vector<Bits> ga,gb,gba;array<Bits,6> haszero;H zcap;
 long long nodesA=0,nodesB=0,limit=LLONG_MAX;bool aborted=false;vector<int> ca,cb;
 Solver(int K):k(K),u(10-K),A(comps(17)),B(comps(16-K)){
  // reorder by support deficit and then maximum entry; improves color order and search.
  auto sortf=[](const H&a,const H&b){int x=__builtin_popcount(mask(a)),y=__builtin_popcount(mask(b));if(x!=y)return x>y;int q=*max_element(a.begin(),a.end()),r=*max_element(b.begin(),b.end());if(q!=r)return q>r;return a<b;};
  sort(A.begin(),A.end(),sortf);sort(B.begin(),B.end(),sortf);
  int na=A.size(),nb=B.size();za.resize(na);zb.resize(nb);
  ga.assign(na,Bits(na));gb.assign(nb,Bits(nb));gba.assign(nb,Bits(na));for(auto&v:haszero)v=Bits(na);
  for(int i=0;i<na;i++){za[i]=63^mask(A[i]);for(int l=0;l<6;l++)if(za[i]>>l&1)haszero[l].set(i);}
  for(int i=0;i<nb;i++)zb[i]=63^mask(B[i]);
  for(int i=0;i<na;i++)for(int j=0;j<i;j++){int s=ov(A[i],A[j]);if(s>0&&s<=8){ga[i].set(j);ga[j].set(i);}}
  for(int i=0;i<nb;i++)for(int j=0;j<i;j++)if(ov(B[i],B[j])<=7-k){gb[i].set(j);gb[j].set(i);}
  for(int i=0;i<nb;i++)for(int j=0;j<na;j++){int s=ov(B[i],A[j]);if(s>0&&s<=8)gba[i].set(j);}
  cerr<<"built global graphs "<<na<<" "<<nb<<"\n";
 }
 bool consume(int z,H&cap){for(int j=0;j<6;j++)if((z>>j&1)&&cap[j]==0)return false;for(int j=0;j<6;j++)if(z>>j&1)cap[j]--;return true;}
 void restrictA(Bits&p,const H&cap){for(int j=0;j<6;j++)if(cap[j]==0)p.exclude(haszero[j]);}
 // A greedy coloring gives a rigorous prefix clique upper bound.
 void color(const Bits&P,vector<int>&order,vector<int>&bounds){Bits rest=P;int col=0;while(rest.any()){col++;Bits avail=rest;for(int v=avail.first();v>=0;v=avail.first()){order.push_back(v);bounds.push_back(col);rest.clr(v);avail.clr(v);avail.exclude(ga[v]);}}}
 bool searchA(Bits P,int need,H cap){
  if(++nodesA+nodesB>limit){aborted=true;return false;}if(need==0)return true;restrictA(P,cap);if(P.count()<need)return false;
  int zsum=accumulate(cap.begin(),cap.end(),0); // first order sorted by increasing zero counts.
  int zmin=0,cnt=0;for(int j=0;j<(int)P.a.size()&&cnt<need;j++){U w=P.a[j];while(w&&cnt<need){int i=j*64+__builtin_ctzll(w);zmin+=__builtin_popcount(za[i]);cnt++;w&=w-1;}}if(zmin>zsum)return false;
  vector<int>order,bounds;color(P,order,bounds);for(int i=(int)order.size()-1;i>=0;i--){if(bounds[i]<need)return false;int v=order[i];if(!P.get(v))continue;H c=cap;if(consume(za[v],c)){ca.push_back(v);Bits Q=P;Q.intersect(ga[v]);if(searchA(move(Q),need-1,c))return true;ca.pop_back();if(aborted)return false;}P.clr(v);}return false;
 }
 bool searchB(Bits PA,vector<int> PB,int need,H cap){
  if(++nodesB+nodesA>limit){aborted=true;return false;}if(need==0)return searchA(move(PA),u,cap);if((int)PB.size()<need)return false;
  // try dense marked rows first; filter zeros now.
  for(int i=0;i<(int)PB.size();i++){if((int)PB.size()-i<need)break;int v=PB[i];H c=cap;if(!consume(zb[v],c))continue;Bits Q=PA;Q.intersect(gba[v]);restrictA(Q,c);if(Q.count()<u)continue;
   vector<int> V;for(int j=i+1;j<(int)PB.size();j++)if(gb[v].get(PB[j]))V.push_back(PB[j]);if((int)V.size()<need-1)continue;
   cb.push_back(v);if(searchB(move(Q),move(V),need-1,c))return true;cb.pop_back();if(aborted)return false;
  }return false;
 }
 int solve(const Case&x){nodesA=nodesB=0;ca.clear();cb.clear();aborted=false;for(int i=0;i<6;i++)zcap[i]=10-x.g[i][i];auto a=candidates(x,A,0,k),b=candidates(x,B,1,k);Bits PA(A.size());for(int i:a)PA.set(i);if(searchB(move(PA),move(b),k,zcap))return 1;return aborted?-1:0;}
 void show(){cerr<<"witness\n";for(int i:ca){for(int v:A[i])cerr<<v<<" ";cerr<<" A0\n";}for(int i:cb){for(int v:B[i])cerr<<v<<" ";cerr<<" A1\n";}}
};
int main(int argc,char**argv){int k=atoi(argv[1]);int lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):INT_MAX;long long limit=argc>4?atoll(argv[4]):LLONG_MAX;Solver s(k);s.limit=limit;int n;cin>>n;int no=0,yes=0,lim=0;long long an=0,bn=0;for(int i=0;i<n;i++){Case c;for(int&v:c.h)cin>>v;for(auto&g:c.g)for(int&v:g)cin>>v;if(i<lo||i>=hi)continue;int r=s.solve(c);an+=s.nodesA;bn+=s.nodesB;if(r==0)no++;if(r==1){yes++;cout<<i<<" YES "<<s.nodesA<<" "<<s.nodesB<<endl;s.show();}if(r<0){lim++;cout<<i<<" LIMIT "<<s.nodesA<<" "<<s.nodesB<<endl;}if(i%25==0)cerr<<"i="<<i<<" no="<<no<<" yes="<<yes<<" lim="<<lim<<" A="<<an<<" B="<<bn<<endl;}
 cerr<<"k="<<k<<" no="<<no<<" yes="<<yes<<" lim="<<lim<<" A="<<an<<" B="<<bn<<endl;
}
