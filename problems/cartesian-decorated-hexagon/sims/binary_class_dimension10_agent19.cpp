// Independent alternating-cycle certificates for decorated hexagons in K5 powers.
// C++17, no solver dependencies. All arithmetic exact.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
using namespace std;
using U=uint32_t;
int rows[5],cols[5],size_[10],majority[10],dm[5],charged[10];
int pc(U x){return __builtin_popcount(x);}
// A=3-majority or 4-minority; B=3-minority,4-majority or 5-majority.
// Agent31 categories: M3,M4,M5,m3,m4.
int cat(int line,int bit){return bit==majority[line]?size_[line]-3:3+size_[line]-3;}
bool A(int c){return c==0||c==4;}
constexpr int W[5][5]={{1,0,0,0,2},{0,2,1,1,0},{0,1,3,1,0},{0,1,1,1,1},{2,0,0,1,3}};
long long tested=0,bad10=0,bad11=0,badBinary=0,alt=0,extra10=0,bad9=0,extra9=0;
U adj[25],witness[25][25];int path_[6];
int take(U& a){int x=__builtin_ctz(a);a&=a-1;return x;}
bool representatives(int k,U used){if(k==6)return true;U a=witness[path_[k]][path_[(k+1)%6]]&~used;while(a){int x=take(a);if(representatives(k+1,used|(1u<<x)))return true;}return false;}
bool cycle(int k,int a,U used){if(k==6)return path_[1]<path_[5]&&(adj[path_[5]]&(1u<<a))&&representatives(0,used);U b=adj[path_[k-1]]&~used&~((1u<<(a+1))-1);while(b){int x=take(b);path_[k]=x;if(cycle(k+1,a,used|(1u<<x)))return true;}return false;}
bool decorated_any(){fill(adj,adj+25,0);for(int l=0;l<10;l++){U mask=0;int x=l<5?rows[l]:cols[l-5];for(int j=0;j<5;j++)if(((x>>j)&1)==majority[l])mask|=1u<<(l<5?5*l+j:5*j+l-5);U a=mask;while(a){int i=take(a);U b=mask^(1u<<i);adj[i]|=b;while(b){int j=take(b);witness[i][j]=mask&~((1u<<i)|(1u<<j));}}}for(int x=0;x<25;x++){path_[0]=x;if(cycle(1,x,1u<<x))return true;}return false;}
// A rich alternating six-cycle uses 3 rows/columns, off-diagonal cells.
// The sole possible collision between two spare sets occurs at a diagonal
// cell that is the only spare in BOTH its row and its column.
bool decorated_alt(){
 for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)for(int k=j+1;k<5;k++){
  const int rr[3]={i,j,k};
  for(int a=0;a<5;a++)for(int b=a+1;b<5;b++)for(int c=b+1;c<5;c++){
   int cc[3]={a,b,c};
   do{
    bool ok=true;
    for(int u=0;u<3;u++)for(int v=0;v<3;v++){
     bool rich=(dm[rr[u]]>>cc[v])&1;
     if(u!=v&&!rich)ok=false;
     if(u==v&&rich&&size_[rr[u]]==3&&size_[cc[v]+5]==3)ok=false;
    }
    if(ok)return true;
   }while(next_permutation(cc,cc+3));
  }
 }
 return false;
}
void plane(){
 ++tested;fill(cols,cols+5,0);fill(dm,dm+5,0);fill(charged,charged+10,0);
 for(int i=0;i<5;i++)for(int j=0;j<5;j++)cols[j]|=((rows[i]>>j)&1)<<i;
 int k[6]={},e[6]={},m=0,F=0,Y=0;
 for(int l=0;l<10;l++){
  int x=l<5?rows[l]:cols[l-5];majority[l]=pc(x)>=3;size_[l]=max(pc(x),5-pc(x));++k[size_[l]];
 }
 for(int i=0;i<5;i++)for(int j=0;j<5;j++){
  int bit=(rows[i]>>j)&1,a=cat(i,bit),b=cat(j+5,bit);
  F+=W[a][b];Y+=A(a)==A(b)?(A(a)?4:5):0;
  if(a<3&&b<3){dm[i]|=1<<j;++m;}
 }
 for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){
  int common=dm[i]&dm[j];
  for(int a=0;a<5;a++)if((common>>a)&1)for(int b=a+1;b<5;b++)if((common>>b)&1){
   charged[i]|=1<<(5*a+b);charged[j]|=1<<(5*a+b);
   charged[5+a]|=1<<(5*i+j);charged[5+b]|=1<<(5*i+j);
  }
 }
 for(int l=0;l<10;l++)e[size_[l]]+=pc(charged[l]);
 int qm[10]={},q=0;
 for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)for(int a=0;a<5;a++)for(int b=a+1;b<5;b++){
  int z=(rows[i]>>a)&1;if(((rows[i]>>b)&1)!=z||((rows[j]>>a)&1)!=z||((rows[j]>>b)&1)!=z)continue;
  int line[4]={i,j,5+a,5+b},pair[4]={5*a+b,5*a+b,5*i+j,5*i+j};int nr=0;for(int l:line)nr+=(majority[l]==z);
  if(nr==3)for(int t=0;t<4;t++)if(majority[line[t]]!=z){if(size_[line[t]]!=3)exit(1);qm[line[t]]|=1<<pair[t];}
 }
 for(int l=0;l<10;l++)q+=pc(qm[l]);
 bool fail9=88*e[3]+368*e[4]+280*q-68*k[3]-276*k[4]<24;bad9+=fail9;
 bool fail10=F-3*e[3]-2*e[4]>1;
 bool fail11=125*m-70*(e[3]+e[4]+e[5])-54*k[4]-101*k[5]>845;
 bool failBinary=3*Y-45*e[3]-18*e[4]-9*e[5]-3*k[4]-5*k[5]>-8;
 bad10+=fail10;bad11+=fail11;badBinary+=failBinary;
 bool found=decorated_alt();alt+=found;
 if(fail9&&!found){if(!decorated_any()){cerr<<"Agent7 failure\n";exit(1);}++extra9;}
 if(fail10&&!found){if(!decorated_any()){cerr<<"Agent31 failure\n";exit(1);}++extra10;}
 if((fail11||failBinary)&&!found){cerr<<"FAILED "<<fail10<<fail11<<failBinary<<" row masks: ";for(int x:rows)cerr<<x<<' ';cerr<<'\n';exit(1);}
}
void rec(int i,int low){if(i==5){plane();return;}for(int x=low;x<32;x++){rows[i]=x;rec(i+1,x);}}
int C2(int a){return a*(a-1)/2;}
int main(){
 rec(0,0);int min31=100000,nprof=0;
 for(int a=0;a<=10;a++)for(int b=0;b<=10-a;b++)for(int c=0;c<=10-a-b;c++)for(int d=0;d<=10-a-b-c;d++){
  int v[5]={a,b,c,d,10-a-b-c-d},T=0;++nprof;
  for(int i=0;i<5;i++)for(int j=i;j<5;j++)T+=W[i][j]*(i==j?C2(v[i]):v[i]*v[j]);
  min31=min(min31,T-3*v[0]-v[1]-8*v[4]);
 }
 cout<<"planes="<<tested<<" alternating_D="<<alt<<" survivors="<<tested-alt<<'\n';
 cout<<"violations11="<<bad11<<" violations10_agent31="<<bad10<<" violations10_binary="<<badBinary<<" agent31_non_alternating_needed="<<extra10<<'\n';
 cout<<"violations9_agent7="<<bad9<<" non_alternating_needed="<<extra9<<'\n';
 cout<<"agent31_vertex_profiles="<<nprof<<" minimum="<<min31<<'\n';
 return !(tested==376992&&nprof==1001&&min31==2);
}
