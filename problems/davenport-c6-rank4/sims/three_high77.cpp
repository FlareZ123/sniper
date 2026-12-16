// Exhaustive active-label box-covering relaxation for three constant 7-fibers.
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
struct Choice{Mask m;int count;array<int,3>x;};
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
 Tensor(const array<Vec,4>&a){
  int F[8]={1};for(auto&v:a){int N[8]={};for(int m=0;m<8;m++){
   N[m]=(N[m]+F[m]*v[3])%5;for(int j=0;j<3;j++)if(!(m>>j&1))N[m|(1<<j)]=(N[m|(1<<j)]+F[m]*v[j])%5;
  }copy(N,N+8,F);}
  for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=0;k<4;k++){
   int m=0;bool ok=true;for(int u:{i,j,k})if(u<3){if(m>>u&1){ok=false;break;}m|=1<<u;}
   if(ok)t[i][j][k]=2*F[7^m]%5;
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
 Sums S;S.ls.reserve(10000);for(int a=0;a<8;a++)for(int b=0;b<8;b++)for(int c=0;c<8;c++)S.insert(a+10*b+100*c);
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
// Return whether a relaxation survives for this choice of basis active type.
bool search(array<int,3> hi,array<int,4> act,const string&pattern,bool enumerate=false){
 int coord[16];fill(coord,coord+16,-1);int basis[4]={hi[0],hi[1],hi[2],0};
 for(int j=0;j<8;j++){int b=0;for(int t=0;t<3;t++)if(j>>t&1)b^=basis[t];assert(coord[b]<0);coord[b]=j;}
 for(int b=1;b<16;b++)if(coord[b]<0){basis[3]=b;break;}
 for(int j=8;j<16;j++){int b=basis[3];for(int t=0;t<3;t++)if(j>>t&1)b^=basis[t];assert(coord[b]<0);coord[b]=j;}
 int ba[4];for(int i=0;i<4;i++)ba[i]=coord[act[i]];
 bool any=false;int knownmask=0;for(int g:hi)knownmask|=1<<(g-4);for(int g:act)knownmask|=1<<(g-4);
 vector<vector<array<int,3>>> knownclasses;vector<int> highgood;
 for(auto&cl:C3){bool ok=true;for(int m:cl)if(m&~knownmask)ok=false;if(ok){vector<array<int,3>> v;for(int m:cl){auto is=inds(m);v.push_back({is[0],is[1],is[2]});}knownclasses.push_back(v);}}
 int himask=0;for(int g:hi)himask|=1<<(g-4);bool high_is_good=false;for(auto&cl:C3)if(cl.size()==1&&cl[0]==himask)high_is_good=true;
 vector<int> twohigh[3];for(int j=0;j<3;j++)for(int i=0;i<4;i++){
  int m=(himask^(1<<(hi[j]-4)))|(1<<(act[i]-4));for(auto&cl:C3)if(cl.size()==1&&cl[0]==m)twohigh[j].push_back(i);
 }
 for(int w1=0;w1<5;w1++)for(int w2=0;w2<5;w2++)for(int w3=0;w3<5;w3++){
  int ws[4]={1,w1,w2,w3},omit[4]={};for(int i=0;i<4;i++){omit[i]=2;for(int j=0;j<4;j++)if(i!=j)omit[i]=omit[i]*ws[j]%5;}
  // The chosen basis type is the first active type with nonzero fourth coordinate.
  bool canonical=true;for(int i=1;i<4;i++)if(act[i]<act[0]&&ws[i])canonical=false;if(!canonical)continue;
  int t0=2*w1*w2*w3%5;if(high_is_good&&t0!=1)continue;
  vector<Constraint> cs;tested++;
  for(int r0=0;r0<4;r0++)for(int r1=0;r1<4;r1++)for(int r2=0;r2<4;r2++)for(int r3=0;r3<4;r3++){
   if(!(r0|r1|r2|r3))continue;
   if((r0+w1*r1+w2*r2+w3*r3)%5)continue;
   int b=((r0&1)?ba[0]:0)^((r1&1)?ba[1]:0)^((r2&1)?ba[2]:0)^((r3&1)?ba[3]:0);
   if(b&8)continue;
   cs.push_back({{r1,r2,r3},b});
  }
  int n=cs.size();Mask full{};for(int k=0;k<n;k++)full[k>>6]|=1ull<<(k&63);
  vector<Choice> choices[3];int mx[3]={};
  for(int j=0;j<3;j++){
   for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++){
    int xx[4]={0,a,b,c},s=0;for(int i=0;i<4;i++)s+=xx[i]*omit[i];bool ok=true;for(int i:twohigh[j])if((t0*xx[i]+ws[i]*s)%5!=1)ok=false;if(!ok)continue;
    Mask m{};for(int k=0;k<n;k++){auto&z=cs[k];int target=(z.b>>j&1)?1:2;if((a*z.r[0]+b*z.r[1]+c*z.r[2])%5==target)m[k>>6]|=1ull<<(k&63);}
    int count=pop(m);mx[j]=max(mx[j],count);choices[j].push_back({m,count,{a,b,c}});
   }
  }
  if(choices[0].empty()||choices[1].empty()||choices[2].empty()||mx[0]+mx[1]+mx[2]<n)continue;
  // Sort for an exact cardinality cutoff, not a heuristic omission.
  for(auto&v:choices)sort(v.begin(),v.end(),[](auto&a,auto&b){return a.count>b.count;});
  for(auto&a:choices[0]){
   if(a.count+mx[1]+mx[2]<n)break;
   for(auto&b:choices[1]){
    if(a.count+b.count+mx[2]<n)break;
    auto ab=bor(a.m,b.m);int miss=n-pop(ab);if(miss>mx[2])continue;
    Mask missing{};for(int j=0;j<4;j++)missing[j]=full[j]&~ab[j];
    for(auto&c:choices[2]){
     if(c.count<miss)break;branchcount++;
     if(!covers(c.m,missing))continue;
     covercount++;
     array<Vec,4> av={Vec{0,0,0,1},Vec{a.x[0],b.x[0],c.x[0],w1},Vec{a.x[1],b.x[1],c.x[1],w2},Vec{a.x[2],b.x[2],c.x[2],w3}};
     Tensor T(av);array<Vec,12> ys{};for(int j=0;j<3;j++)ys[hi[j]-4][j]=1;for(int j=0;j<4;j++)ys[act[j]-4]=av[j];
     bool ok=true;for(auto&cl:knownclasses){int v=0;for(auto is:cl)v+=T.eval(ys[is[0]],ys[is[1]],ys[is[2]]);if(v%5!=1){ok=false;break;}}
     if(!ok)continue;top_pass++;if(!complete(pattern,coord,T,ys,knownmask))continue;any=true;
     cout<<"SURVIVOR "<<pattern<<" basis "<<act[0]<<" w "<<w1<<w2<<w3<<" X ";
     for(auto v:{a.x,b.x,c.x})for(auto t:v)cout<<t;
     cout<<" constraints "<<n<<"\n";
     if(!enumerate)return true;
    }
   }
  }
 }
 return any;
}
int main(int argc,char**argv){
 init_classes();init_group();init_eqs();ifstream in(argc>1?argv[1]:"constant_patterns77.txt");string s;int patterns=0,dead=0;
 while(in>>s){if(count(s.begin(),s.end(),'3')!=3)continue;array<int,3> hi;array<int,4> act;int h=0,a=0;
  for(int g=0;g<12;g++){if(s[g]=='3')hi[h++]=g+4;else if(s[g]=='1')act[a++]=g+4;}assert(h==3&&a==4);
  bool any=false;for(int j=0;j<4;j++){auto b=act;swap(b[0],b[j]);if(search(hi,b,s,argc>2)){any=true;if(argc<=2)break;}}
  patterns++;dead+=!any;cerr<<s<<" "<<(any?"survives":"excluded")<<"\n";
 }
 cerr<<"patterns "<<patterns<<" excluded "<<dead<<" w assignments "<<tested<<" cover witnesses "<<covercount<<" top pass "<<top_pass<<" no domain "<<no_domain<<" pure empty "<<pure_empty<<" all domains "<<with_domains<<" dfs nodes "<<dfs_nodes<<" full MZS "<<full_mzs<<" final masks checked "<<branchcount<<"\n";
}
