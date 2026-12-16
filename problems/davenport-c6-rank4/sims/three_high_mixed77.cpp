// Exhaustive active-label box-covering relaxation for two constant 7-fibers and one constant 5-fiber.
#include <array>
#include <vector>
#include <iostream>
#include <fstream>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <string>
#include <set>
using namespace std;
using Mask=array<uint64_t,4>;
struct Choice{Mask m;int count;int x;};
int pop(const Mask&a){int n=0;for(auto x:a)n+=__builtin_popcountll(x);return n;}
Mask bor(const Mask&a,const Mask&b){Mask c;for(int j=0;j<4;j++)c[j]=a[j]|b[j];return c;}
bool covers(const Mask&a,const Mask&b){for(int j=0;j<4;j++)if((a[j]&b[j])!=b[j])return false;return true;}
struct Constraint{array<int,3>r;int b;};
long long tested=0,covercount=0,branchcount=0,top_pass=0;
using Vec=array<int,4>;
vector<vector<int>> C3;
void init_classes(){
 int dw[16];for(int w=0;w<16;w++){dw[w]=0;for(int g=0;g<12;g++)dw[w]|=(__builtin_popcount(w&(g+4))&1)<<g;}
 for(int m=0;m<4096;m++)if(__builtin_popcount(m)==3){vector<int> cl;for(int d:dw){int v=m^d;if(__builtin_popcount(v)==3)cl.push_back(v);}if(m==*min_element(cl.begin(),cl.end()))C3.push_back(cl);}
 assert(C3.size()==116);
}
struct Tensor{
 int t[4][4][4]{};
 Tensor(const array<Vec,5>&a){
  int F[12]={1};for(auto&v:a){int N[12]={};for(int m=0;m<12;m++){
   N[m]=(N[m]+F[m]*v[3])%5;
   if(!(m&1))N[m+1]=(N[m+1]+F[m]*v[0])%5;
   if(!(m&2))N[m+2]=(N[m+2]+F[m]*v[1])%5;
   if(m<8)N[m+4]=(N[m+4]+F[m]*v[2])%5;
  }copy(N,N+12,F);}
  for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=0;k<4;k++){
   int c[4]={};for(int u:{i,j,k})c[u]++;
   if(c[0]<=1&&c[1]<=1&&c[2]<=2)t[i][j][k]=2*F[(1-c[0])+2*(1-c[1])+4*(2-c[2])]%5;
  }
 }
 int eval(const Vec&a,const Vec&b,const Vec&c)const{
  int s=0;for(int i=0;i<4;i++)if(a[i])for(int j=0;j<4;j++)if(b[j])for(int k=0;k<4;k++)if(c[k])s+=a[i]*b[j]*c[k]*t[i][j][k];return s%5;
 }
};
vector<int> inds(int m){vector<int> v;for(int g=0;g<12;g++)if(m>>g&1)v.push_back(g);return v;}

int add2[100][100],gid[16][625],negid[10000];
Vec digit5(int a){Vec v;for(int j=0;j<4;j++){v[j]=a%5;a/=5;}return v;}
int id5(const Vec&v){return v[0]+5*v[1]+25*v[2]+125*v[3];}
int addg(int a,int b){return add2[a%100][b%100]+100*add2[a/100][b/100];}
void init_group(){
 for(int a=0;a<100;a++)for(int b=0;b<100;b++)add2[a][b]=((a%10+b%10)%10)+10*((a/10+b/10)%10);
 for(int a=0;a<10000;a++){int x=a,b=0,w=1;for(int j=0;j<4;j++){b+=w*((10-x%10)%10);w*=10;x/=10;}negid[a]=b;}
 for(int b=0;b<16;b++)for(int a=0;a<625;a++){auto v=digit5(a);int z=0,w=1;for(int j=0;j<4;j++){int x=v[j];if((x&1)!=(b>>j&1))x+=5;z+=w*x;w*=10;}gid[b][a]=z;}
}
struct Sums{
 array<unsigned char,10000> has{};vector<int> ls;
 void insert(int x){if(!has[x]){has[x]=1;ls.push_back(x);}}
 bool push(int x){if(has[negid[x]])return false;int n=ls.size();for(int i=0;i<n;i++)insert(addg(ls[i],x));return true;}
};
long long no_domain=0,pure_empty=0,with_domains=0,dfs_nodes=0,all_top_fail=0,full_mzs=0;
struct Linear{Vec c;int b;};
struct Eqs{int mask;vector<array<int,3>> triples;};
vector<Eqs> eqs;
void init_eqs(){for(auto&cl:C3){Eqs e{};for(int m:cl){e.mask|=m;auto is=inds(m);e.triples.push_back({is[0],is[1],is[2]});}eqs.push_back(e);}}
int check_eq(const Eqs&e,const Tensor&T,const array<Vec,12>&Y){int a=0;for(auto is:e.triples)a+=T.eval(Y[is[0]],Y[is[1]],Y[is[2]]);return a%5==1;}
// Exact subset-sum extension. The last singleton is forced by total sum.
bool complete(const string&pattern,const int*coord,const Tensor&T,array<Vec,12>&Y,int knownmask){
 Sums S;S.ls.reserve(10000);for(int a=0;a<8;a++)for(int b=0;b<8;b++)for(int c=0;c<6;c++)S.insert(a+10*b+100*c);
 Vec total{};for(int g=0;g<12;g++)if(knownmask>>g&1){
  int n=2*(pattern[g]-'0')+1;for(int j=0;j<4;j++)total[j]=(total[j]+n*Y[g][j])%5;
  if(n==3){int a=gid[coord[g+4]][id5(Y[g])];for(int k=0;k<3;k++)if(!S.push(a))return false;}
 }
 // Check every possible value of each remaining singleton against known subset sums and all
 // cubic equations involving only that singleton and known labels.
 array<vector<int>,12> domains;vector<int> unknown;
 for(int g=0;g<12;g++)if(!(knownmask>>g&1)){
  vector<Linear> L;int mask=knownmask|(1<<g);
  for(auto&e:eqs)if(!(e.mask&~mask)&&(e.mask>>g&1)){
   // Representatives are disjoint, so at most one term contains g.
   Linear l{};int constant=0;for(auto is:e.triples){
    int k=-1;for(int j=0;j<3;j++)if(is[j]==g)k=j;
    if(k<0)constant+=T.eval(Y[is[0]],Y[is[1]],Y[is[2]]);
    else{for(int j=0;j<4;j++){Vec u{};u[j]=1;l.c[j]=T.eval(u,Y[is[(k+1)%3]],Y[is[(k+2)%3]]);}}
   }l.b=(1-constant%5+5)%5;L.push_back(l);
  }
  int pure=0;for(int a=1;a<625;a++){
   if(S.has[negid[gid[coord[g+4]][a]]])continue;pure++;
   auto v=digit5(a);bool ok=true;for(auto&l:L){int b=0;for(int j=0;j<4;j++)b+=v[j]*l.c[j];if(b%5!=l.b){ok=false;break;}}
   if(ok)domains[g].push_back(a);
  }
  if(domains[g].empty()){no_domain++;pure_empty+=pure==0;
   cout<<"DEAD "<<pattern<<" "<<g+4<<" "<<pure<<" ";for(int h=0;h<12;h++)cout<<id5(Y[h])<<(h==11?'\n':' ');return false;}
  unknown.push_back(g);
 }
 with_domains++;sort(unknown.begin(),unknown.end(),[&](int a,int b){return domains[a].size()<domains[b].size();});
 // Last variable forced. Every earlier proper subset must be nonzero; with total zero,
 // zero-sum-freeness of the sequence minus its last term implies minimality.
 auto dfs=[&](auto&&self,int d,int mask,const Sums&ss,Vec sum)->bool{
  dfs_nodes++;int g=unknown[d];if(d+1==(int)unknown.size()){
   Vec v;for(int j=0;j<4;j++)v[j]=(5-sum[j])%5;int a=id5(v);
   if(find(domains[g].begin(),domains[g].end(),a)==domains[g].end())return false;
   Y[g]=v;for(auto&e:eqs)if(!check_eq(e,T,Y)){all_top_fail++;return false;}
   full_mzs++;cout<<"FULL MINIMAL SEQUENCE "<<pattern<<" labels ";for(auto&y:Y)cout<<id5(y)<<",";cout<<"\n";return true;
  }
  for(int a:domains[g]){int z=gid[coord[g+4]][a];if(ss.has[negid[z]])continue;Y[g]=digit5(a);int m=mask|(1<<g);bool ok=true;
   for(auto&e:eqs)if(!(e.mask&~m)&&(e.mask>>g&1)&&!check_eq(e,T,Y)){ok=false;break;}if(!ok)continue;
   Sums next=ss;bool good=next.push(z);assert(good);Vec st;for(int j=0;j<4;j++)st[j]=(sum[j]+Y[g][j])%5;
   if(self(self,d+1,m,next,st))return true;
  }return false;
 };
 return dfs(dfs,0,knownmask,S,total);
}
// A count vector r=(r1,r2,r3,r4) lies in 0..3^4.  For a fixed
// fourth-coordinate tuple w, r0 is forced by odd coordinate four.
// Precompute two masks for r0 parity, for each x and high coordinate.
array<int,4> digits[625],counts[256];unsigned char dot[625][256];
void init_dot(){
 for(int x=0;x<625;x++)digits[x]=digit5(x);
 for(int r=0;r<256;r++)for(int j=0;j<4;j++)counts[r][j]=(r>>(2*j))&3;
 for(int x=0;x<625;x++)for(int r=0;r<256;r++){
  int z=0;for(int j=0;j<4;j++)z+=digits[x][j]*counts[r][j];dot[x][r]=z%5;
 }
}
Mask safe[3][625][2];
Mask aandor(const Mask&a,const Mask&b,const Mask&c,const Mask&d){Mask o;for(int i=0;i<4;i++)o[i]=(a[i]&b[i])|(c[i]&d[i]);return o;}
void prep_masks(const array<int,5>&ba,int bs[256]){
 for(int r=0;r<256;r++){
  int b=0;for(int j=0;j<4;j++)if(counts[r][j]&1)b^=ba[j+1];bs[r]=b;
 }
 for(int j=0;j<3;j++)for(int x=0;x<625;x++)for(int e=0;e<2;e++){
  Mask m{};for(int r=1;r<256;r++){
   int b=bs[r]^(e?ba[0]:0);int p=(b>>j)&1;int v=dot[x][r];
   // High box has counts 0..7,0..7,0..5 respectively. Noncancelable
   // residues are 1,2 on the first two axes and 1,2,3,4 on axis three.
   bool ok=(v==(p?1:2))||(j==2&&v==(p?3:4));
   if(ok)m[r>>6]|=1ull<<(r&63);
  }safe[j][x][e]=m;
 }
}
long long passed_card=0,passed_pair=0;
bool search(array<int,3> hi,array<int,5> act,const string&pattern,bool enumerate=false){
 int coord[16];fill(coord,coord+16,-1);int basis[4]={hi[0],hi[1],hi[2],0};
 for(int j=0;j<8;j++){int b=0;for(int t=0;t<3;t++)if(j>>t&1)b^=basis[t];assert(coord[b]<0);coord[b]=j;}
 for(int b=1;b<16;b++)if(coord[b]<0){basis[3]=b;break;}
 for(int j=8;j<16;j++){int b=basis[3];for(int t=0;t<3;t++)if(j>>t&1)b^=basis[t];assert(coord[b]<0);coord[b]=j;}
 array<int,5> ba;for(int i=0;i<5;i++)ba[i]=coord[act[i]];
 int bs[256];prep_masks(ba,bs);
 bool any=false;int knownmask=0;for(int g:hi)knownmask|=1<<(g-4);for(int g:act)knownmask|=1<<(g-4);
 vector<vector<array<int,3>>> knownclasses;
 for(auto&cl:C3){bool ok=true;for(int m:cl)if(m&~knownmask)ok=false;if(ok){vector<array<int,3>> v;for(int m:cl){auto is=inds(m);v.push_back({is[0],is[1],is[2]});}knownclasses.push_back(v);}}
 int himask=0;for(int g:hi)himask|=1<<(g-4);bool high_is_good=false;for(auto&cl:C3)if(cl.size()==1&&cl[0]==himask)high_is_good=true;
 vector<int> twohigh[3];for(int j=0;j<3;j++)for(int i=0;i<5;i++){
  int m=(himask^(1<<(hi[j]-4)))|(1<<(act[i]-4));for(auto&cl:C3)if(cl.size()==1&&cl[0]==m)twohigh[j].push_back(i);
 }
 for(int w=0;w<625;w++){
  int ws[5]={1,digits[w][0],digits[w][1],digits[w][2],digits[w][3]};
  bool canonical=true;for(int i=1;i<5;i++)if(act[i]<act[0]&&ws[i])canonical=false;if(!canonical)continue;
  tested++;
  Mask valid[2]{};for(int r=1;r<256;r++){
   int r0=(5-dot[w][r])%5;if(r0>3)continue;int b=bs[r]^((r0&1)?ba[0]:0);if(b&8)continue;
   valid[r0&1][r>>6]|=1ull<<(r&63);
  }
  Mask full=bor(valid[0],valid[1]);int n=pop(full);
  // Coefficients in prod (w_i + x_i t) mod t^3; x_0=0, w_0=1.
  int omit[4]={};for(int i=0;i<4;i++){omit[i]=2;for(int k=0;k<4;k++)if(k!=i)omit[i]=omit[i]*ws[k+1]%5;}
  int omit2[4][4]{};for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){int a=2;for(int k=0;k<4;k++)if(k!=i&&k!=j)a=a*ws[k+1]%5;omit2[i][j]=omit2[j][i]=a;}
  vector<Choice> choices[3];int mx[3]={};int t12s[625];
  for(int j=0;j<3;j++)for(int x=0;x<625;x++){
   if(j==2){
    int t12=0,t13=0;for(int k=0;k<4;k++){t12+=digits[x][k]*omit[k];for(int l=k+1;l<4;l++)t13+=digits[x][k]*digits[x][l]*omit2[k][l];}
    t12%=5;t13%=5;t12s[x]=t12;
    if(!t12&&!t13)continue; // some good triple contains the two 7-types
    if(high_is_good&&t12!=1)continue;
    bool ok=true;for(int i:twohigh[2])if((t12*(i?digits[x][i-1]:0)+t13*ws[i])%5!=1)ok=false;if(!ok)continue;
   }
   Mask m=aandor(safe[j][x][0],valid[0],safe[j][x][1],valid[1]);int c=pop(m);mx[j]=max(mx[j],c);choices[j].push_back({m,c,x});
  }
  if(choices[2].empty()||mx[0]+mx[1]+mx[2]<n)continue;passed_card++;
  for(auto&v:choices)sort(v.begin(),v.end(),[](auto&a,auto&b){return a.count>b.count;});
  // Use 5-fiber axis first. Other two high-pair conditions depend on
  // x3 and xj only; evaluate them before joining masks.
  for(auto&c:choices[2]){
   if(c.count+mx[0]+mx[1]<n)break;
   const auto&z=digits[c.x];int t12=t12s[c.x];
   int omitz[4]={};for(int i=0;i<4;i++)for(int k=0;k<4;k++)if(i!=k)omitz[i]+=omit2[i][k]*z[k];
   auto compatible=[&](int j,int x){ // missing high coordinate j=0,1
    const auto&v=digits[x];int h=0,l=0;for(int i=0;i<4;i++){h+=v[i]*omit[i];l+=v[i]*omitz[i];}h%=5;l%=5;
    if(!t12&&!h&&!l)return false;
    for(int i:twohigh[j])if((t12*(i?v[i-1]:0)+h*(i?z[i-1]:0)+l*ws[i])%5!=1)return false;
    return true;
   };
   vector<const Choice*> A,B;int mm[2]={};
   for(int j=0;j<2;j++)for(auto&a:choices[j]){
    if(a.count+c.count+mx[1-j]<n)break;
    if(!compatible(j,a.x))continue;
    auto ac=bor(a.m,c.m);int v=pop(ac);if(v+mx[1-j]<n)continue;
    (j?B:A).push_back(&a);mm[j]=max(mm[j],a.count);
   }
   if(A.empty()||B.empty()||mm[0]+mm[1]+c.count<n)continue;passed_pair++;
   for(auto*ap:A){auto&a=*ap;if(a.count+c.count+mm[1]<n)break;
    auto ac=bor(a.m,c.m);int miss=n-pop(ac);if(miss>mm[1])continue;
    Mask missing{};for(int j=0;j<4;j++)missing[j]=full[j]&~ac[j];
    for(auto*bp:B){auto&b=*bp;if(b.count<miss)break;branchcount++;if(!covers(b.m,missing))continue;covercount++;
     array<Vec,5> av{};av[0]={0,0,0,1};for(int i=1;i<5;i++)av[i]={digits[a.x][i-1],digits[b.x][i-1],digits[c.x][i-1],ws[i]};
     Tensor T(av);array<Vec,12> ys{};for(int j=0;j<3;j++)ys[hi[j]-4][j]=1;for(int j=0;j<5;j++)ys[act[j]-4]=av[j];
     cout<<"COVER "<<pattern;for(auto&v:ys)cout<<" "<<id5(v);cout<<"\n";
     bool ok=true;for(auto&cl:knownclasses){int v=0;for(auto is:cl)v+=T.eval(ys[is[0]],ys[is[1]],ys[is[2]]);if(v%5!=1){ok=false;break;}}
     if(!ok)continue;top_pass++;if(!complete(pattern,coord,T,ys,knownmask))continue;any=true;
     cout<<"SURVIVOR "<<pattern<<" basis "<<act[0]<<" w "<<w<<" X "<<a.x<<","<<b.x<<","<<c.x<<" constraints "<<n<<"\n";
     if(!enumerate)return true;
    }
   }
  }
 }
 return any;
}
int main(int argc,char**argv){
 init_classes();init_group();init_eqs();init_dot();ifstream in(argc>1?argv[1]:"constant_patterns77.txt");string s;int patterns=0,dead=0;
 while(in>>s){if(count(s.begin(),s.end(),'3')!=2||count(s.begin(),s.end(),'2')!=1)continue;array<int,3> hi;array<int,5> act;int h=0,a=0;
  for(int g=0;g<12;g++){if(s[g]=='3')hi[h++]=g+4;else if(s[g]=='1')act[a++]=g+4;else if(s[g]=='2')hi[2]=g+4;}assert(h==2&&a==5);
  bool any=false;for(int j=0;j<5;j++){auto b=act;swap(b[0],b[j]);if(search(hi,b,s,argc>2)){any=true;if(argc<=2)break;}}
  patterns++;dead+=!any;cerr<<s<<" "<<(any?"survives":"excluded")<<"\n";
 }
 cerr<<"patterns "<<patterns<<" excluded "<<dead<<" w assignments "<<tested<<" cover witnesses "<<covercount<<" top pass "<<top_pass<<" no domain "<<no_domain<<" pure empty "<<pure_empty<<" all domains "<<with_domains<<" dfs nodes "<<dfs_nodes<<" full MZS "<<full_mzs<<" final masks checked "<<branchcount<<" cardinality survivors "<<passed_card<<" pair joins "<<passed_pair<<"\n";
}
