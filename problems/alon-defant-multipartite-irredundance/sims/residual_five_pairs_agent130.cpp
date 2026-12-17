// Exact five-pair residual exclusion in the ternary five-factor grid.
// Integer bitsets only. See results/ternary-five-five-pairs-agent130.md.
#include <array>
#include <cassert>
#include <chrono>
#include <cstdlib>
#include <utility>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint64_t;

struct Bits{
 std::array<U,4> a{};
 Bits operator&(Bits b)const{return {{a[0]&b.a[0],a[1]&b.a[1],a[2]&b.a[2],a[3]&b.a[3]}};}
 Bits operator|(Bits b)const{return {{a[0]|b.a[0],a[1]|b.a[1],a[2]|b.a[2],a[3]|b.a[3]}};}
 Bits operator~()const{return {{~a[0],~a[1],~a[2],~a[3]}};}
 Bits&operator&=(Bits b){for(int i=0;i<4;i++)a[i]&=b.a[i];return *this;}
 Bits&operator|=(Bits b){for(int i=0;i<4;i++)a[i]|=b.a[i];return *this;}
 bool operator==(Bits b)const{return a==b.a;}
 bool operator<(Bits b)const{return a<b.a;}
 bool any()const{return a[0]||a[1]||a[2]||a[3];}
 int count()const{return __builtin_popcountll(a[0])+__builtin_popcountll(a[1])+__builtin_popcountll(a[2])+__builtin_popcountll(a[3]);}
 void set(int i){a[i/64]|=U(1)<<(i%64);}
 void reset(int i){a[i/64]&=~(U(1)<<(i%64));}
 bool test(int i)const{return a[i/64]>>(i%64)&1;}
 int pop(){for(int i=0;i<4;i++)if(a[i]){int k=__builtin_ctzll(a[i]);a[i]&=a[i]-1;return 64*i+k;}return -1;}
};
static constexpr int N=243;
Bits full,edges243[N],closed243[N],notadj243[N],slices[5][3];
std::array<int,5> words[N];
void init243(){for(int i=0;i<N;i++){full.set(i);int x=i;for(int j=4;j>=0;j--){words[i][j]=x%3;x/=3;slices[j][words[i][j]].set(i);}}for(int i=0;i<N;i++){for(int j=0;j<N;j++){bool adj=true;for(int k=0;k<5;k++)if(words[i][k]==words[j][k]){adj=false;break;}if(adj)edges243[i].set(j);}closed243[i]=edges243[i];closed243[i].set(i);notadj243[i]=full&~edges243[i];}}
bool indep(Bits R,int k,std::vector<int>& I){if(!k)return true;if(R.count()<k)return false;for(int x;(x=R.pop())>=0;){I.push_back(x);if(indep(R&notadj243[x],k-1,I))return true;I.pop_back();}return false;}
// A positive-clause independent hitting solver. All branches are exact.
uint64_t calls243=0;
bool hitting(const std::vector<Bits>& clauses,Bits avail,Bits chosen,Bits& answer){
 calls243++;
 if(clauses.empty()){answer=chosen;return true;}
 Bits m;int mn=N+1;
 std::vector<Bits> restricted;restricted.reserve(clauses.size());
 for(Bits cl:clauses){cl&=avail;int k=cl.count();if(!k)return false;if(k<mn){mn=k;m=cl;}restricted.push_back(cl);}
 for(int x;(x=m.pop())>=0;){
  std::vector<Bits> next;next.reserve(restricted.size());for(Bits cl:restricted)if(!cl.test(x))next.push_back(cl);
  Bits s=chosen;s.set(x);Bits a=avail&~closed243[x];
  if(hitting(next,a,s,answer))return true;
  avail.reset(x);
 }
 return false;
}
std::vector<Bits> minimal(std::vector<Bits> cls){
 std::sort(cls.begin(),cls.end(),[](Bits a,Bits b){int x=a.count(),y=b.count();return x==y?a<b:x<y;});
 std::vector<Bits> out;for(Bits c:cls){bool skip=false;for(Bits d:out)if((c&d)==d){skip=true;break;}if(!skip)out.push_back(c);}return out;
}

using namespace std;
int main(){
 constexpr int b=5,m=10,d=5,q=3;
 init243();
 vector<pair<int,int>> pair5,pair10;
 int lookup5[b][b]={},lookup10[m][m]={};
 for(int i=0;i<b;i++)for(int j=i+1;j<b;j++){lookup5[i][j]=lookup5[j][i]=pair5.size();pair5.push_back({i,j});}
 for(int i=0;i<m;i++)for(int j=i+1;j<m;j++){lookup10[i][j]=lookup10[j][i]=pair10.size();pair10.push_back({i,j});}
 auto bit=[](int i){return U(1)<<i;};
 vector<int> graphs;array<uint32_t,1024> inds{},comps{};
 for(int g=0;g<1024;g++){
  int degree[b]={};for(int k=0;k<10;k++)if(g>>k&1){auto [i,j]=pair5[k];degree[i]++;degree[j]++;}
  bool good=true;for(int z:degree)if(!z)good=false;
  for(int I=0;I<32;I++){
   bool independent=true,clique=true;for(int k=0;k<10;k++){auto [i,j]=pair5[k];if((I>>i&1)&&(I>>j&1)){if(g>>k&1)independent=false;else clique=false;}}
   if(independent){inds[g]|=uint32_t(1)<<I;comps[g]|=uint32_t(1)<<(31^I);}
   if(__builtin_popcount((unsigned)I)==4&&clique)good=false;
  }
  if(good)graphs.push_back(g);
 }
 vector<array<int,10>> trans;array<int,b> perm={0,1,2,3,4};do{array<int,10>T{};for(int k=0;k<10;k++){auto [i,j]=pair5[k];T[k]=lookup5[perm[i]][perm[j]];}trans.push_back(T);}while(next_permutation(perm.begin(),perm.end()));
 vector<array<int,120>> img(1024);for(int g:graphs)for(int t=0;t<120;t++){int h=0;for(int k=0;k<10;k++)if(g>>k&1)h|=1<<trans[t][k];img[g][t]=h;}
 vector<pair<int,int>> shapes;for(int u:graphs)for(int v:graphs){if(v<u||(inds[u]&comps[v]))continue;bool canon=true;for(int t=0;t<120;t++){int x=img[u][t],y=img[v][t];if(x>y)swap(x,y);if(make_pair(x,y)<make_pair(u,v)){canon=false;break;}}if(canon)shapes.push_back({u,v});}
 struct Color{array<int,m> labels;U eq;};vector<Color> colors;
 array<int,m> word{};array<int,q> counts{};counts[0]=1;
 auto gen=[&](auto&&self,int i,int maxlab)->void{if(i==m){U eq=0;for(int k=0;k<(int)pair10.size();k++){auto [a,c]=pair10[k];if(word[a]==word[c])eq|=bit(k);}colors.push_back({word,eq});return;}for(int l=0;l<=min(maxlab+1,2);l++){if(counts[l]>=b-1)continue;word[i]=l;counts[l]++;self(self,i+1,max(maxlab,l));counts[l]--;}};gen(gen,1,0);
 assert(graphs.size()==707&&shapes.size()==1347&&colors.size()==3675);
 cerr<<"graphs "<<graphs.size()<<" shapes "<<shapes.size()<<" colors "<<colors.size()<<endl;
 U total=0,stage[6]={},solves=0,rounds=0,maxcalls=0;int feasible=0,si=0;auto start=chrono::steady_clock::now();
 for(auto [u,v]:shapes){
  U edges=0;for(int k=0;k<10;k++){auto [i,j]=pair5[k];if(u>>k&1)edges|=bit(lookup10[i][j]);if(v>>k&1)edges|=bit(lookup10[i+b][j+b]);}for(int i=0;i<b;i++)edges|=bit(lookup10[i][i+b]);U target=(bit(pair10.size())-1)^edges;
  vector<U> c;vector<array<int,m>> lab;for(auto &p:colors)if(!(p.eq&edges)){c.push_back(p.eq);lab.push_back(p.labels);}
 array<int,d> coord{};
 vector<vector<int>> indep4;
 for(int I=0;I<(1<<m);I++)if(__builtin_popcount((unsigned)I)==b-1){bool independent=true;vector<int> J;for(int r=0;r<m;r++)if(I>>r&1)J.push_back(r);for(int i:J)for(int j:J)if(i<j&&(edges&bit(lookup10[i][j])))independent=false;if(independent)indep4.push_back(J);}

  vector<U> suffix(c.size()+1,0);for(int i=(int)c.size()-1;i>=0;i--)suffix[i]=suffix[i+1]|c[i];
  U cnt=0;auto search=[&](auto&&self,int i,int n,U cover,U meet)->void{if(!n){if(cover==target&&!meet){cnt++;
   array<int,m>X{};Bits xm,C=full;
   for(int r=0;r<m;r++){int id=0;for(int t:coord)id=id*3+lab[t][r];X[r]=id;xm.set(id);C&=notadj243[id];}C&=~xm;
   assert(xm.count()==m);
   for(int r=0;r<m;r++)for(int s=r+1;s<m;s++)assert(edges243[X[r]].test(X[s])==bool(edges&bit(lookup10[r][s])));
   // Every vertex outside the union of closed neighborhoods of candidates is forced in the residual.
   Bits D;for(Bits tmp=C;tmp.any();){int x=tmp.pop();D|=closed243[x];}Bits R=full&~D;
   if(R.count()>3*(b-1)){stage[0]++;return;}
   for(int i=0;i<d;i++)for(int l=0;l<q;l++)if((R&slices[i][l]).count()>=b){stage[1]++;return;}
   // Forced residual independent subset.
   vector<int>I;if(indep(R,b,I)){stage[2]++;return;}
   Bits once,twice;for(int i=0;i<b;i++){Bits t=closed243[X[i]]|closed243[X[i+b]];twice|=once&t;once|=t;}
   if((R&~twice).any()){stage[3]++;return;}
   stage[4]++;
   Bits T=full&~twice;
   for(auto &J:indep4){Bits t=full&~xm;for(int i:J)t&=notadj243[X[i]];T|=t;}
   vector<Bits> M;for(int y;(y=T.pop())>=0;)M.push_back(closed243[y]&C);
   M=minimal(M);
   U before=calls243;
   while(true){
     Bits answer;rounds++;
     if(!hitting(M,C,Bits{},answer)){stage[5]++;break;}
     solves++;Bits H=full;for(Bits a=answer;a.any();){int x=a.pop();H&=~closed243[x];}
     vector<int> W;bool found=false;for(int i=0;i<d&&!found;i++)for(int l=0;l<q&&!found;l++){Bits S=H&slices[i][l];if(S.count()>=b){for(int j=0;j<b;j++)W.push_back(S.pop());found=true;}}
     if(!found)found=indep(H,b,W);
     if(!found){cerr<<"COUNTEREXAMPLE shape "<<u<<","<<v<<" X ";for(int x:X)cerr<<x<<",";cerr<<" A ";for(Bits a=answer;a.any();)cerr<<a.pop()<<",";cerr<<" H ";for(Bits a=H;a.any();)cerr<<a.pop()<<",";cerr<<endl;exit(42);}
     Bits cl;for(int x:W)cl|=closed243[x];cl&=C;
     if((cl&answer).any()){cerr<<"bad constraint"<<endl;exit(1);}
     M.push_back(cl);M=minimal(M);
   }
   maxcalls=max(maxcalls,calls243-before);
   if(stage[4]%10000==0)cerr<<"solved "<<stage[4]<<" candidates calls "<<calls243<<" rounds "<<rounds<<" sat proposals "<<solves<<" maxcalls "<<maxcalls<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
  }return;}if((cover|suffix[i])!=target)return;for(int j=i;j<(int)c.size();j++){if((cover|suffix[j])!=target)break;coord[d-n]=j;self(self,j,n-1,cover|c[j],meet&c[j]);}};search(search,0,d,0,target);
  if(cnt){total+=cnt;feasible++;if(feasible%10==0)cerr<<"shape "<<u<<","<<v<<" colorings "<<c.size()<<" count "<<cnt<<" total "<<total<<" feasible "<<feasible<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}
  if(++si%100==0)cerr<<"done "<<si<<" total "<<total<<endl;
 }
 assert(feasible==329 && total==3055257);
 assert(stage[0]==837360 && stage[1]==1340656 && stage[2]==9780 && stage[3]==0 && stage[4]==867461 && stage[5]==867461);
 assert(solves==0 && rounds==867461 && calls243==3194354 && maxcalls==186);
 for(int i=0;i<6;i++)cout<<"stage "<<i<<" "<<stage[i]<<endl;
 cout<<"calls "<<calls243<<" rounds "<<rounds<<" proposals "<<solves<<" maxcalls "<<maxcalls<<endl;
 cout<<"TOTAL feasible "<<feasible<<" embeddings "<<total<<" time "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
}
