#include <array>
#include <algorithm>
#include <iostream>
#include <vector>
#include <set>
#include <unordered_set>
#include <cstdint>
#include <cassert>
#include <cstdlib>
using namespace std;
using A=array<int,6>;using U=uint64_t;
struct Choice{int b,u,v;};
int P[6][6],rdeg[6][6],cdeg[6][6];Choice R[6][5],C[6][5];int rmax[6],cmax[6],suffix[7],selected[6],selectedS[6];long long nodes=0,leaves=0,cspCalls=0,cspNodes=0,pass=0;int found=0,best=0;
int groupS[6][6],indexS[6][6],viewId[6][6][6];int wS[30][4],wsn[30];int rowSel[6][6];
int mul(int a,int b){int z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&8)a^=11;}return z;}
int divF(int a,int b){for(int i=0;i<8;i++)if(mul(i,b)==a)return i;abort();}
// All clauses positive equalities of two of six variables, each with five values.
struct Clause{int g1,j1,g2,j2;};
vector<Clause> clauses;
bool sat(array<int,6> D){cspNodes++;bool change=true;while(change){change=false;for(auto q:clauses){int a=1<<q.j1,b=1<<q.j2;int &x=D[q.g1],&y=D[q.g2];if(q.g1==q.g2){int z=x&(a|b);if(!z)return false;if(z!=x){x=z;change=true;}continue;}if(x==a||y==b)continue;if(!(x&a)){int z=y&b;if(!z)return false;if(z!=y){y=z;change=true;}}else if(!(y&b)){int z=x&a;if(!z)return false;if(z!=x){x=z;change=true;}}}}
 int g=-1;for(int i=0;i<6;i++)if(__builtin_popcount(D[i])>1&&(g<0||__builtin_popcount(D[i])<__builtin_popcount(D[g])))g=i;if(g<0){for(int i=0;i<6;i++)selectedS[i]=__builtin_ctz(D[i]);return true;}
 int m=D[g];while(m){int b=m&-m;m-=b;auto E=D;E[g]=b;if(sat(E))return true;}return false;
}
bool checkCSP(){cspCalls++;for(auto &r:rowSel)fill(r,r+6,0);for(int i=0;i<6;i++){auto p=R[i][selected[i]];rowSel[p.b][p.u]=1;}
 fill(wsn,wsn+30,0);for(int b=0;b<6;b++)for(int c=0;c<6;c++)if(c!=b&&!rowSel[b][c])for(int d=0;d<6;d++)if(d!=b&&P[c][d]){int v=viewId[b][c][d];assert(v>=0&&v<30&&wsn[v]<4);wS[v][wsn[v]++]=5*groupS[b][d]+indexS[b][d];}
 clauses.clear();for(int v=0;v<30;v++)for(int j=0;j<wsn[v];j++)for(int k=j+1;k<wsn[v];k++){int x=wS[v][j],y=wS[v][k];clauses.push_back({x/5,x%5,y/5,y%5});}array<int,6>D={31,31,31,31,31,31};return sat(D);
}
bool search(int i,int rsum,int cmaxsum,int needed){
 nodes++;if(rsum+suffix[i]+cmaxsum<needed)return false;
 if(i==6){leaves++;int val=rsum; for(int j=0;j<6;j++){int mx=0;for(auto q:C[j]){int cost=q.v;for(int z=0;z<6;z++){auto p=R[z][selected[z]];if(p.b==q.b)cost-=P[p.u][q.u];}mx=max(mx,cost);}val+=mx;}if(val<needed)return false;return checkCSP();}
 for(int j=0;j<5;j++){selected[i]=j;if(search(i+1,rsum+R[i][j].v,cmaxsum,needed))return true;}return false;
}
int main(){
 // nonzero exponent labels: 2 is primitive in F8. labels 0..5 denote 2^(1..6).
 int field[6];field[0]=2;for(int i=1;i<6;i++)field[i]=mul(field[i-1],2);int ID[8][8];for(auto &row:ID)fill(row,row+8,-1);int ix=0;for(int c=2;c<8;c++)for(int d=2;d<8;d++)if(c!=d)ID[c][d]=ix++;
 int cnt[30]={};for(int b=0;b<6;b++)for(int c=0;c<6;c++)for(int d=0;d<6;d++)if(b!=c&&c!=d&&d!=b){int t=ID[divF(field[c]^1,field[b]^1)][divF(field[d]^1,field[b]^1)];assert(t>=0&&t<30);viewId[b][c][d]=t;cnt[t]++;}for(int x:cnt)if(x!=4)abort();
 vector<A> maps;for(int x=0;x<15625;x++){int y=x;A a;for(int i=0;i<6;i++){int z=y%5;y/=5;a[i]=z+(z>=i);}maps.push_back(a);}set<A> seen;vector<A> reps;for(A a:maps)if(!seen.count(a)){reps.push_back(a);A p={0,1,2,3,4,5};do{A z;for(int i=0;i<6;i++)z[p[i]]=p[a[i]];seen.insert(z);}while(next_permutation(p.begin(),p.end()));}cerr<<"reps "<<reps.size()<<"\n";assert(seen.size()==15625);
 long long total=0,near=0,unique=0,ratioNear=0;unordered_set<U> tested;
 for(A a:reps)for(A b:maps){int n=0,oldP[6][6];for(int c=0;c<6;c++)for(int d=0;d<6;d++){oldP[c][d]=c!=d&&a[d]!=c&&b[c]!=d;n+=oldP[c][d];}int base=120-4*n;if(base<42)continue;total++;vector<int> rs,cs;for(int z=0;z<6;z++)for(int u=0;u<6;u++)if(u!=z){int r=0,c=0;for(int v=0;v<6;v++)if(v!=z){r+=oldP[u][v];c+=oldP[v][u];}rs.push_back(r);cs.push_back(c);}sort(rs.rbegin(),rs.rend());sort(cs.rbegin(),cs.rend());int ub=base;for(int k=0;k<6;k++)ub+=rs[k]+cs[k];if(ub<90)continue;near++;
 // Restore every labelling (no quotient by a field automorphism).
 A p={0,1,2,3,4,5};do{U mask=0;for(int c=0;c<6;c++)for(int d=0;d<6;d++){P[c][d]=oldP[p[c]][p[d]];if(P[c][d])mask|=1ULL<<(6*c+d);}if(!tested.insert(mask).second)continue;unique++;
  int ru=0,cu=0;for(int z=0;z<6;z++)for(int u=0;u<6;u++){int rd=0,cd=0;for(int v=0;v<6;v++)if(v!=z){rd+=P[u][v];cd+=P[v][u];}rdeg[z][u]=rd;cdeg[z][u]=cd;}
  for(int k=1;k<=6;k++){int count=0;rmax[k-1]=cmax[k-1]=0;for(int z=0;z<6;z++){int u=((z+1+k)%7)-1;if(u<0)continue;R[k-1][count]={z,u,rdeg[z][u]};C[k-1][count]={z,u,cdeg[z][u]};groupS[z][u]=k-1;indexS[z][u]=count;rmax[k-1]=max(rmax[k-1],rdeg[z][u]);cmax[k-1]=max(cmax[k-1],cdeg[z][u]);count++;}if(count!=5)abort();ru+=rmax[k-1];cu+=cmax[k-1];}
  if(base+ru+cu<90)continue;ratioNear++;suffix[6]=0;for(int i=5;i>=0;i--)suffix[i]=suffix[i+1]+rmax[i];if(search(0,0,cu,90-base)){
    pass++;cerr<<"PASS a ";for(int v:a)cerr<<v;cerr<<" b ";for(int v:b)cerr<<v;cerr<<" p ";for(int v:p)cerr<<v;cerr<<" R ";for(int v:selected)cerr<<v;cerr<<" S ";for(int v:selectedS)cerr<<v;cerr<<"\n";return 1;}
 }while(next_permutation(p.begin(),p.end()));
 }
 cout<<"total "<<total<<" near "<<near<<" unique "<<unique<<" ratioNear "<<ratioNear<<" pass "<<pass<<" nodes "<<nodes<<" leaves "<<leaves<<" cspCalls "<<cspCalls<<" cspNodes "<<cspNodes<<"\n";
}
