#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <string>
#include <map>
using namespace std;
struct GF {
 int q,m,mod; vector<vector<int>> mul; vector<int> inv;
 GF(int m):q(1<<m),m(m),mod(m==2?7:m==3?11:m==4?19:m==5?37:m==6?67:131),mul(q,vector<int>(q)),inv(q) {
  for(int a=0;a<q;++a)for(int b=0;b<q;++b){int x=a,y=b,z=0;while(y){if(y&1)z^=x;x<<=1;y>>=1;if(x&q)x^=mod;}mul[a][b]=z;if(z==1)inv[a]=b;}
  for(int a=1;a<q;++a)assert(inv[a]&&mul[a][inv[a]]==1);
 }
 int pow(int a,int k){int z=1;while(k){if(k&1)z=mul[z][a];a=mul[a][a];k>>=1;}return z;}
 int vec(int x,int y,int z){return x|(y<<m)|(z<<(2*m));}
 int scale(int a,int v){return vec(mul[a][v&(q-1)],mul[a][(v>>m)&(q-1)],mul[a][v>>(2*m)]);}
 array<int,3> coord(int v){return {v&(q-1),(v>>m)&(q-1),v>>(2*m)};}
 int det(int x,int y,int z){auto a=coord(x),b=coord(y),c=coord(z);return mul[a[0]][mul[b[1]][c[2]]^mul[b[2]][c[1]]]^mul[a[1]][mul[b[0]][c[2]]^mul[b[2]][c[0]]]^mul[a[2]][mul[b[0]][c[1]]^mul[b[1]][c[0]]];}
};
int main(int argc,char**argv){if(argc<3)return 2;int m=stoi(argv[1]);if(m<2||m>6)return 2;string typ=argv[2]; GF F(m);int q=F.q;vector<int>D;for(int t=0;t<q;++t){int f;if(typ=="LS"){assert(q==16); f=F.pow(t,12)^F.pow(t,10)^F.mul[F.pow(2,11)][F.pow(t,8)]^F.pow(t,6)^F.mul[F.pow(2,2)][F.pow(t,4)]^F.mul[F.pow(2,9)][F.pow(t,2)];}else if(typ=="Payne"){assert(q==32);f=F.pow(t,26)^F.pow(t,16)^F.pow(t,6);}else if(typ=="Cherowitzo"){assert(q==32);f=F.pow(t,8)^F.pow(t,10)^F.pow(t,28);}else if(typ=="OP"){assert(q==32);f=0;for(auto [k,e]:vector<pair<int,int>>{{4,0},{6,11},{8,20},{10,11},{12,6},{14,11},{16,0},{18,11},{20,20},{22,11},{24,6},{26,11},{28,0}})f^=F.mul[F.pow(2,e)][F.pow(t,k)];}else f=F.pow(t,stoi(typ)); D.push_back(F.vec(1,t,f));}D.push_back(F.vec(0,1,0));D.push_back(F.vec(0,0,1));
 for(int i=0;i<q+2;++i)for(int j=i+1;j<q+2;++j)for(int k=j+1;k<q+2;++k)assert(F.det(D[i],D[j],D[k]));
 vector<uint8_t>N(q*q*q);vector<int>Nlist;for(int d:D)for(int t=1;t<q;++t){int v=F.scale(t,d);assert(!N[v]);N[v]=1;Nlist.push_back(v);}long long tests=0,zero=0,checks=0;int minval=q*q,maxrow=0,maxcol=0;bool diagonal=true;map<int,long long>hist;
 bool all=argc>3&&string(argv[3])=="all";
 for(int i=0;i<q+2;++i)for(int j=i+1;j<q+2;++j){int x=D[i],e=D[j];vector<vector<int>> C(q);for(int r=1;r<q;++r){int y=F.scale(r,e);for(int v:Nlist){int z=x^v;if(z&&N[z^y])C[r].push_back(z);}assert(C[r].size()==size_t(q+1));}
 vector<vector<int>> row(q,vector<int>(q)),col(q,vector<int>(q));
 // scale common set by a to get C(a*x,l*e), l=a*r2
 vector<vector<vector<int>>> SC(q,vector<vector<int>>(q));for(int a=2;a<q;++a)for(int r2=1;r2<q;++r2){for(int z:C[r2])SC[a][r2].push_back(F.scale(a,z));}
 for(int a=2;a<q;++a)for(int r2=1;r2<q;++r2){int l=F.mul[a][r2];for(int r1=1;r1<q;++r1){if(r1==l)continue;++tests;int n=0;for(int z:C[r1]){for(int w:SC[a][r2]){++checks;if(N[z^w]){++n;if(!all)break;}}if(n&&!all)break;}
 if(all){++hist[n];minval=min(minval,n);}if(!n){int b=F.mul[r1][F.inv[l]];++zero;++row[l][a];++col[l][b];diagonal &= a==b;if(zero<=10)cerr<<"zero pair "<<i<<","<<j<<" x "<<x<<" y "<<F.scale(l,e)<<" a "<<a<<" b "<<F.mul[r1][F.inv[l]]<<"\n";}}
 }
 for(int l=1;l<q;++l)for(int a=2;a<q;++a){maxrow=max(maxrow,row[l][a]);maxcol=max(maxcol,col[l][a]);}
 }
 if(typ=="LS"){
  // Literal zero-entry example; both fibers survive deletion at P.
  int x=F.vec(1,0,0),y=F.vec(12,13,3),P=F.vec(12,7,5),a=6,b=6;
  assert(N[P]&&!N[P^x]&&!N[P^y]);int deletedCommon=0;
  vector<int> L,R;
  for(int z=0;z<q*q*q;++z){
   if(N[z^x]&&N[z^y]&&(z==P||N[z^P]))++deletedCommon;
   if(z&&N[z^x]&&N[z^F.scale(b,y)])L.push_back(z);
   if(z&&N[z^F.scale(a,x)]&&N[z^y])R.push_back(z);
  }
  assert(deletedCommon==1&&L.size()==size_t(q+1)&&R.size()==size_t(q+1));
  for(int z:L){assert(z!=P&&!N[z^P]);for(int w:R)assert(!N[z^w]);}
  for(int w:R)assert(w!=P&&!N[w^P]);
 }
 long long expected=1LL*(q+2)*(q+1)/2*(q-1)*(q-2)*(q-2);assert(tests==expected);
 cout<<"q="<<q<<" type="<<typ<<" tests="<<tests<<" zeros="<<zero<<" checks="<<checks<<" maxrow="<<maxrow<<" maxcol="<<maxcol<<" diagonal="<<diagonal;if(all){cout<<" min="<<minval<<" histogram=";for(auto [k,v]:hist)cout<<k<<":"<<v<<",";}cout<<"\n";
}
