// Exact characteristic-three codimension-four primitive permanull cores.
// Compile: g++ -O3 -std=c++17 codim4_F3_cores_agent17.cpp -o /tmp/c4 && /tmp/c4
#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
struct Vec {array<int,4> a{};};
int code(Vec v){int x=0;for(int i=0;i<4;i++)x=x*3+v.a[i];return x;}
Vec decode(int x){Vec v;for(int i=3;i>=0;i--){v.a[i]=x%3;x/=3;}return v;}
Vec norm(Vec v){for(int i=0;i<4;i++)if(v.a[i]){if(v.a[i]==2)for(int &x:v.a)x=2*x%3;break;}return v;}
int dot(Vec a,Vec b){int x=0;for(int i=0;i<4;i++)x+=a.a[i]*b.a[i];return x%3;}
vector<Vec>P,V;
vector<int>vi,axis;
int idx[81];
int perm(const vector<Vec>&A,int h){int ans=0;int t[4]={0,1,2,3};do{int a=1;for(int i=0;i<h;i++)a=a*A[t[i]].a[i]%3;ans=(ans+a)%3;}while(next_permutation(t,t+h));return ans;}
struct Bits {array<U,4>a{};void set(int i){a[i/64]|=1ull<<(i%64);}Bits& operator|=(const Bits&o){for(int i=0;i<4;i++)a[i]|=o.a[i];return *this;}bool operator==(const Bits&o)const{return a==o.a;}};
Bits bad0,bad1[36],bad2[36][36],bad3[36][36][36],ALL;
U ok[36][36][36];
struct Space{int h;vector<Vec>rows;vector<int>piv;};
vector<Space>spaces;
// All RREF row subspaces of F3^4 of ranks 1,2,3.
void gspaces(int h,int start,vector<int>&p){if((int)p.size()==h){vector<Vec>R(h);for(int i=0;i<h;i++)R[i].a[p[i]]=1;vector<pair<int,int>>free;for(int i=0;i<h;i++)for(int j=p[i]+1;j<4;j++)if(find(p.begin(),p.end(),j)==p.end())free.push_back({i,j});int n=1;for(auto q:free)n*=3;for(int v=0;v<n;v++){int w=v;for(auto [i,j]:free){R[i].a[j]=w%3;w/=3;}spaces.push_back({h,R,p});}return;}for(int j=start;j<4;j++){p.push_back(j);gspaces(h,j+1,p);p.pop_back();}}
Vec project(const Space&s,Vec v){Vec w;for(int i=0;i<s.h;i++)w.a[i]=dot(s.rows[i],v);return w;}
// A proper dual subspace is disqualified as a permanull container as soon as
// one h-column nonpivot permanent is nonzero.  Include the original nonpivot
// identity columns of its own RREF, as well as added projective columns.
void badmarks(int si,const Space&s){
 const int h=s.h;vector<Vec>base;
 for(int j=0;j<4;j++)if(find(s.piv.begin(),s.piv.end(),j)==s.piv.end()){Vec a;a.a[j]=1;base.push_back(project(s,a));}
 vector<Vec>C;for(auto v:V)C.push_back(project(s,v));
 auto bad=[&](vector<Vec>c){for(int mask=0;mask<(1<<(int)base.size());mask++)if(__builtin_popcount((unsigned)mask)==h-(int)c.size()){vector<Vec>A=c;for(int i=0;i<(int)base.size();i++)if((mask>>i)&1)A.push_back(base[i]);if(perm(A,h))return true;}return false;};
 if(bad({}))bad0.set(si);
 if(h>=1)for(int i=0;i<36;i++)if(bad({C[i]}))bad1[i].set(si);
 if(h>=2)for(int i=0;i<36;i++)for(int j=i+1;j<36;j++)if(bad({C[i],C[j]}))bad2[i][j].set(si);
 if(h>=3)for(int i=0;i<36;i++)for(int j=i+1;j<36;j++)for(int k=j+1;k<36;k++)if(bad({C[i],C[j],C[k]}))bad3[i][j][k].set(si);
}
array<U,37>nodes{},good{};
vector<U>gsets[37];
vector<int>chosen;
U axesmask;
// Exhaust all subsets of the 36 nonaxis projective directions whose every
// 4-subset permanent is zero. No support cutoff or plane pruning.
void dfs(U cand,Bits bad){
 int m=chosen.size();nodes[m]++;
 if(bad==ALL){good[m]++;U H=axesmask;for(int i:chosen)H|=1ull<<vi[i];gsets[m].push_back(H);}
 while(cand){
  int i=__builtin_ctzll(cand);cand&=cand-1;
  U next=cand;Bits nb=bad;nb|=bad1[i];
  for(int j:chosen)nb|=bad2[j][i];
  for(int a=0;a<m;a++)for(int b=a+1;b<m;b++){int j=chosen[a],k=chosen[b];next&=ok[j][k][i];nb|=bad3[j][k][i];}
  chosen.push_back(i);dfs(next,nb);chosen.pop_back();
 }
}
bool inverse_basis(const array<Vec,4>&B,array<Vec,4>&inv){
 int A[4][8]{};for(int i=0;i<4;i++){for(int j=0;j<4;j++)A[i][j]=B[j].a[i];A[i][i+4]=1;}
 for(int j=0;j<4;j++){int k=j;while(k<4&&!A[k][j])k++;if(k==4)return false;for(int i=0;i<8;i++)swap(A[j][i],A[k][i]);int d=A[j][j];for(int i=0;i<8;i++)A[j][i]=A[j][i]*d%3;for(int k=0;k<4;k++)if(k!=j){int d=A[k][j];for(int i=0;i<8;i++)A[k][i]=(A[k][i]+3-d*A[j][i]%3)%3;}}
 for(int i=0;i<4;i++)for(int j=0;j<4;j++)inv[i].a[j]=A[i][j+4];return true;
}
pair<map<U,int>,int> orbit_images(U H){
 vector<Vec>S;for(int i=0;i<40;i++)if((H>>i)&1)S.push_back(P[i]);
 int t=S.size(),nb=0;map<U,int>out;
 // Every PGL transformation sending H to a set containing the axes has a
 // unique unordered preimage basis, an axis permutation and 2^3 signs.
 for(int i=0;i<t;i++)for(int j=i+1;j<t;j++)for(int k=j+1;k<t;k++)for(int l=k+1;l<t;l++){
  array<Vec,4>inv;if(!inverse_basis({S[i],S[j],S[k],S[l]},inv))continue;nb++;
  vector<Vec>C;for(auto v:S){Vec w;for(int i=0;i<4;i++)w.a[i]=dot(inv[i],v);C.push_back(w);}
  int perm[4]={0,1,2,3};do{for(int signs=0;signs<8;signs++){
   U M=0;for(auto v:C){Vec w;for(int i=0;i<4;i++)w.a[i]=v.a[perm[i]]*(i&&((signs>>(i-1))&1)?2:1)%3;int a=idx[code(norm(w))];assert(a>=0);M|=1ull<<a;}assert((M&axesmask)==axesmask);out[M]++;
  }}while(next_permutation(perm,perm+4));
 }
 return {out,nb};
}
U factorial(int t){U z=1;for(int i=2;i<=t;i++)z*=i;return z;}
void printH(U H){for(int i=0;i<40;i++)if((H>>i)&1){cout<<" ";for(int a:P[i].a)cout<<a;}}
void orbits(){
 const U PGL=12130560;
 const map<int,pair<int,U>>expected={{7,{3,127680}},{8,{17,9354240}},{9,{13,42649600}},{10,{3,40140800}}};
 for(int m=0;m<=36;m++)if(!gsets[m].empty()){
  set<U>all(gsets[m].begin(),gsets[m].end()),todo=all;
  U labeled=0,projective=0;int t=m+4,norb=0;
  while(!todo.empty()){
   U rep=*todo.begin();auto [imgs,nb]=orbit_images(rep);int stabilizer=imgs.begin()->second;
   assert(nb*192==(int)imgs.size()*stabilizer);assert(PGL%stabilizer==0);
   for(auto [H,k]:imgs){assert(k==stabilizer&&all.count(H));todo.erase(H);}
   U numerator=factorial(t)*(1ull<<(t-1));assert(numerator%stabilizer==0);
   labeled+=numerator/stabilizer;projective+=PGL/stabilizer;norb++;
   cout<<"orbit t="<<t<<" nb="<<nb<<" stab="<<stabilizer<<" axis="<<imgs.size()<<" projective="<<PGL/stabilizer<<" labeled="<<numerator/stabilizer<<" rep:";printH(rep);cout<<"\n";
  }
  assert(expected.at(t).first==norb&&expected.at(t).second==labeled);
  cout<<"TOTAL t="<<t<<" orbits="<<norb<<" axis="<<all.size()<<" projective="<<projective<<" labeled="<<labeled<<"\n";
 }
}
int main(){
 fill(idx,idx+81,-1);
 for(int i=1;i<81;i++){Vec v=decode(i);if(code(norm(v))==i){idx[i]=P.size();P.push_back(v);}}
 for(int i=0;i<(int)P.size();i++){int wt=0;for(int x:P[i].a)wt+=x!=0;if(wt==1){axis.push_back(i);axesmask|=1ull<<i;}else {vi.push_back(i);V.push_back(P[i]);}}
 assert(P.size()==40&&V.size()==36);
 for(int h=1;h<=3;h++){vector<int>p;gspaces(h,0,p);}
 assert(spaces.size()==210);
 for(int i=0;i<210;i++){ALL.set(i);badmarks(i,spaces[i]);}
 for(int i=0;i<36;i++)for(int j=i+1;j<36;j++)for(int k=j+1;k<36;k++){U mask=0;for(int l=k+1;l<36;l++)if(perm({V[i],V[j],V[k],V[l]},4)==0)mask|=1ull<<l;ok[i][j][k]=mask;}
 dfs((1ull<<36)-1,bad0);
 array<U,37> wantnodes{1,36,630,7140,21743,8076,1372,480,180,40,4};
 array<U,37> wantgood{0,0,0,1784,16536,7068,532};
 assert(nodes==wantnodes&&good==wantgood);
 for(int m=0;m<=10;m++)cout<<m<<" nodes "<<nodes[m]<<" primitive "<<good[m]<<"\n";
 orbits();cout<<"PASS\n";
}
