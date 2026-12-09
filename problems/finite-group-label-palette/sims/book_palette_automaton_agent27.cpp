#include <bits/stdc++.h>
using namespace std;
using U=uint16_t;using V=vector<U>;
struct State{int type,p;V e,c;bool live=true;};
enum{R,B,T,P1,P2,Q,Z,NT};
const char*names[]={"root","block","transfer","path1","path2","book-pages","page-elimination"};
struct Group{
 int n,d;bool cyc;int lab[2];U full;vector<vector<U>> sums,shifts,projA,projB; U actual[8][2][16]{};
 Group(int n_,bool c):n(n_),d(c?4:2),cyc(c),full((1u<<n)-1){lab[0]=1;lab[1]=c?3:2;
  sums.assign(1<<n,vector<U>(1<<n));for(int a=0;a<(1<<n);a++)for(int b=0;b<(1<<n);b++)for(int i=0;i<n;i++)if(a>>i&1)for(int j=0;j<n;j++)if(b>>j&1)sums[a][b]|=1u<<add(i,j);
  int z=d*d;shifts.assign(1u<<z,vector<U>(z));for(unsigned m=0;m<(1u<<z);m++)for(int k=0;k<z;k++){unsigned m2=m;while(m2){int a=__builtin_ctz(m2);m2&=m2-1;int i=(a/d+k/d)%d,j=(a%d+k%d)%d;shifts[m][k]|=1u<<(i*d+j);}}
  projA.assign(1u<<(d*d),vector<U>(1u<<d));projB=projA;
  for(unsigned m=0;m<(1u<<(d*d));m++)for(int k=0;k<(1<<d);k++)for(int i=0;i<d;i++)for(int j=0;j<d;j++)if(m>>(i*d+j)&1){if(k>>j&1)projA[m][k]|=1u<<i;if(k>>i&1)projB[m][k]|=1u<<j;}
  for(int p=0;p<8;p++)for(int e=0;e<2;e++)for(int mask=0;mask<(1<<d);mask++)for(int j=0;j<d;j++)if(mask>>j&1)actual[p][e][mask]|=1u<<add(contribution(p,j),lab[e]);
 }
 int add(int a,int b)const{return cyc?(a+b)%n:a^b;}
 int neg(int a)const{return cyc?(n-a)%n:a;}
 int sub(int a,int b)const{return add(a,neg(b));}
 int contribution(int p,int r)const{return cyc?(p+2*r)%n:((p&1)^ (r&1)?1:0) ^ ((r&1)?2:0);}
 U canon(U x)const{return __builtin_popcount((unsigned)x)>=2?full:x;}
 V id()const{return V(n,1);}
 bool feasible(const V&A)const{for(int s=0;s<n;s++)if(A[s]>>s&1)return true;return false;}
 V combine(const V&A,const V&D)const{V v(n);for(int s=0;s<n;s++)v[s]=sums[A[s]][D[s]];return v;}
 V edge(const V&A)const{V v(n);for(int s=0;s<n;s++)for(int i=0;i<2;i++)for(int t=0;t<n;t++)if(t!=s&&(A[t]>>sub(t,lab[i])&1))v[s]|=1u<<lab[i];return v;}
 V trans(const V&A)const{V v(4);for(int i=0;i<2;i++)for(int j=0;j<2;j++)for(int t=0;t<n;t++)if(A[t]>>sub(t,add(lab[i],lab[j]))&1)v[2*i+j]|=1u<<t;return v;}
 V start(const V&A)const{V v(n*4);for(int s=0;s<n;s++)for(int i=0;i<2;i++)for(int j=0;j<2;j++)v[4*s+2*i+j]=canon(A[2*i+j]&~(1u<<s));return v;}
 V extend(const V&A,const V&D)const{V v(n*4);for(int s=0;s<n;s++)for(int i=0;i<2;i++)for(int k=0;k<2;k++){U u=0;for(int j=0;j<2;j++){U a=A[4*s+2*i+j];if(!a)continue;U allowed=(__builtin_popcount((unsigned)a)>=2?full:full&~a);u|=D[2*j+k]&allowed;}v[4*s+2*i+k]=canon(u);}return v;}
 V close(const V&A)const{V v(n);for(int s=0;s<n;s++)for(int i=0;i<2;i++)for(int j=0;j<2;j++)if(A[4*s+2*i+j]&~(1u<<s))v[s]|=1u<<add(lab[i],lab[j]);return v;}
 V page(const V&A)const{V v(n*n);for(int s=0;s<n;s++)for(int t=0;t<n;t++)for(int i=0;i<2;i++)for(int j=0;j<2;j++)if(A[2*i+j]&~((1u<<s)|(1u<<t)))v[s*n+t]|=1u<<(i*d+j);return v;}
 U pairSum(U a,U b)const{if(!a||!b)return 0;unsigned f=(1u<<(d*d))-1;if(a==f||b==f)return f;if(__builtin_popcount((unsigned)a)>__builtin_popcount((unsigned)b))swap(a,b);U out=0;while(a){int i=__builtin_ctz((unsigned)a);a&=a-1;out|=shifts[b][i];if(out==f)break;}return out;}
 V parallel(const V&A,const V&D)const{V v(n*n);for(int i=0;i<n*n;i++)v[i]=pairSum(A[i],D[i]);return v;}
 // Root is one spine endpoint. Other spine endpoint decorated by A.
 V term(const V&P,int p,const V&A)const{V v(n);U allow[8][2]{};for(int t=0;t<n;t++)for(int e=0;e<2;e++)for(int r=0;r<d;r++)if(A[t]>>sub(t,add(contribution(p,r),lab[e]))&1)allow[t][e]|=1u<<r;
   for(int s=0;s<n;s++)for(int t=0;t<n;t++)if(t!=s){U m=P[s*n+t];for(int e=0;e<2;e++)v[s]|=actual[p][e][projA[m][allow[t][e]]];}return v;}
 V eliminate(const V&P,int p,const V&A)const{V v(2*n*n);U allow[8][2][2]{};for(int x=0;x<n;x++)for(int e=0;e<2;e++)for(int a=0;a<2;a++)for(int r=0;r<d;r++)if(A[x]>>sub(x,add(add(contribution(p,r),lab[e]),lab[a]))&1)allow[x][e][a]|=1u<<r;
   // Each x contributes an allowed second-terminal contribution set for each t,a.
   U tmp[8][8][2]{};for(int x=0;x<n;x++)for(int t=0;t<n;t++)if(x!=t){U m=P[x*n+t];for(int a=0;a<2;a++)for(int e=0;e<2;e++)tmp[x][t][a]|=actual[p][e][projB[m][allow[x][e][a]]];}
   for(int s=0;s<n;s++)for(int t=0;t<n;t++)if(s!=t)for(int x=0;x<n;x++)if(x!=s&&x!=t)for(int a=0;a<2;a++)v[(s*n+t)*2+a]|=tmp[x][t][a];return v;}
 V pageRoot(const V&Z,const V&A)const{V v(n);U allow[8][2]{};for(int t=0;t<n;t++)for(int b=0;b<2;b++)for(int r=0;r<n;r++)if(A[t]>>sub(t,add(r,lab[b]))&1)allow[t][b]|=1u<<r;
   for(int s=0;s<n;s++)for(int t=0;t<n;t++)if(s!=t)for(int a=0;a<2;a++)for(int b=0;b<2;b++)if(Z[(s*n+t)*2+a]&allow[t][b])v[s]|=1u<<add(lab[a],lab[b]);return v;}

};
Group E(4,false),C(8,true);
vector<unique_ptr<State>> all;
array<vector<int>,NT> ids;
array<unordered_map<string,vector<int>>,NT> buckets;
array<size_t,NT> counts{};
size_t checks=0;
bool pageRootOn=true,booksOn=true;
string key(int p,const V&e){string s(sizeof(int)+e.size()*sizeof(U),'\0');memcpy(s.data(),&p,sizeof(int));memcpy(s.data()+sizeof(int),e.data(),e.size()*sizeof(U));return s;}
bool leq(const V&a,const V&b){if(a.size()!=b.size())abort();for(size_t i=0;i<a.size();i++)if(a[i]&~b[i])return false;return true;}
int push(int t,int p,V e,V c){checks++;if(none_of(e.begin(),e.end(),[](U x){return x;}))return -1;auto&b=buckets[t][key(p,e)];for(int j:b)if(all[j]->live&&leq(all[j]->c,c))return -1;
 for(int j:b)if(all[j]->live&&leq(c,all[j]->c)){all[j]->live=false;counts[t]--;}
 if(t==R&&E.feasible(e)&&!C.feasible(c)){cerr<<"BAD root\n";for(U x:e)cerr<<x<<",";cerr<<"\n";for(U x:c)cerr<<x<<",";cerr<<"\n";exit(2);}int j=all.size();all.push_back(make_unique<State>(State{t,p,move(e),move(c),true}));ids[t].push_back(j);b.push_back(j);counts[t]++;return j;}
vector<int> active(int t){vector<int> r;for(int j:ids[t])if(all[j]->live)r.push_back(j);return r;}
void combineRB(State&a,State&b){push(R,0,E.combine(a.e,b.e),C.combine(a.c,b.c));}
void extendPT(State&a,State&b){push(P2,0,E.extend(a.e,b.e),C.extend(a.c,b.c));}
void bookTerm(State&a,State&b){push(B,0,E.term(a.e,a.p,b.e),C.term(a.c,a.p,b.c));}
void bookElim(State&a,State&b){push(Z,0,E.eliminate(a.e,a.p,b.e),C.eliminate(a.c,a.p,b.c));}
void bookPageRoot(State&a,State&b){push(B,0,E.pageRoot(a.e,b.e),C.pageRoot(a.c,b.c));}
void pagesJoin(State&a,State&b){push(Q,(a.p+1)%8,E.parallel(a.e,E.page(b.e)),C.parallel(a.c,C.page(b.c)));}
void process(State&a){
 if(a.type==R){push(B,0,E.edge(a.e),C.edge(a.c));push(T,0,E.trans(a.e),C.trans(a.c));for(int j:active(B))combineRB(a,*all[j]);if(booksOn)for(int j:active(Q)){bookTerm(*all[j],a);if(pageRootOn)bookElim(*all[j],a);}if(pageRootOn)for(int j:active(Z))bookPageRoot(*all[j],a);}
 else if(a.type==B){for(int j:active(R))combineRB(*all[j],a);}
 else if(a.type==T){push(P1,0,E.start(a.e),C.start(a.c));for(int k:{P1,P2})for(int j:active(k))extendPT(*all[j],a);if(booksOn){push(Q,1,E.page(a.e),C.page(a.c));for(int j:active(Q))pagesJoin(*all[j],a);}}
 else if(a.type==P1||a.type==P2){if(a.type==P2)push(B,0,E.close(a.e),C.close(a.c));for(int j:active(T))extendPT(a,*all[j]);}
 else if(a.type==Q){for(int j:active(T))pagesJoin(a,*all[j]);for(int j:active(R)){bookTerm(a,*all[j]);if(pageRootOn)bookElim(a,*all[j]);}}
 else if(a.type==Z){for(int j:active(R))bookPageRoot(a,*all[j]);}
}
void stats(size_t i){cerr<<"processed "<<i<<" inserted "<<all.size()<<" checks "<<checks;for(int t=0;t<NT;t++)cerr<<" "<<names[t]<<"="<<counts[t];cerr<<"\n";}
int main(int argc,char**argv){if(argc>1&&string(argv[1])=="central")pageRootOn=false;if(argc>1&&string(argv[1])=="cactus")booksOn=pageRootOn=false;push(R,0,E.id(),C.id());for(size_t i=0;i<all.size();i++){if(all[i]->live)process(*all[i]);if(i%1000==0)stats(i);if(all.size()>300000){stats(i);cerr<<"CAP\n";return 3;}}stats(all.size());cerr<<"CLOSURE PASS\n";
 // Check every operation over final lower reps again; any new state signals incompleteness.
 auto before=all.size();checks=0;for(int t=0;t<NT;t++)for(int j:active(t))process(*all[j]);if(all.size()!=before){cerr<<"VERIFY FAIL\n";return 4;}stats(before);cerr<<"VERIFY PASS\n";
 ofstream out("certificate.txt");for(int t=0;t<NT;t++)for(int j:active(t)){const auto&a=*all[j];out<<a.type<<" "<<a.p;for(U x:a.e)out<<" "<<x;for(U x:a.c)out<<" "<<x;out<<"\n";}
}
