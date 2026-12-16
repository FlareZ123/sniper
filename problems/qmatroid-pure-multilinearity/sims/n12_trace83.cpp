#include <array>
#include <vector>
#include <iostream>
#include <fstream>
#include <cassert>
#include <algorithm>
using namespace std;using M=unsigned short;
int act(M A,int h){int z=0;for(int i=0;i<4;i++)if(h>>i&1)z^=(A>>(4*i))&15;return z;}
int rankof[65536],ker[65536];
vector<M> span(vector<M>const&b){vector<M>s{0};for(M a:b){int n=s.size();for(int i=0;i<n;i++)s.push_back(s[i]^a);}return s;}
vector<M> orth(vector<M> v){array<M,16> row{};for(M a:v)for(int i=0;i<16&&a;i++)if(a>>i&1){if(row[i])a^=row[i];else{row[i]=a;break;}}vector<M> out;for(int j=0;j<16;j++)if(!row[j]){M a=1<<j;for(int i=15;i>=0;i--)if(row[i]&&__builtin_parity(a&row[i]))a^=1<<i;out.push_back(a);}return out;}
int main(int argc,char**argv){assert(argc==2);for(int m=0;m<65536;m++){unsigned im=0;for(int p=0;p<16;p++){int y=act(m,p);im|=1u<<y;if(p&&!y)ker[m]|=1<<p;}rankof[m]=__builtin_ctz(__builtin_popcount(im));}ifstream in(argv[1]);assert(in);int type,k,aut,three;unsigned a,b,c,d,e;long long classes=0,nonzero=0,total=0,maxr=0;while(in>>type>>k>>aut>>three>>a>>b>>c>>d>>e){if(k!=2)continue;vector<M>B{M(a),M(b),M(c),M(d),M(e)};auto bs=span(B);vector<int>UV;for(M z:bs)if(rankof[z]==2)UV.push_back(ker[z]);assert(UV.size()==2&&!(UV[0]&UV[1]));int P[16]{};for(int u=0;u<16;u++)if(u==0||(UV[0]>>u&1))for(int v=0;v<16;v++)if(v==0||(UV[1]>>v&1))P[u^v]=u;auto Q=B;for(M m:B){M z=0;for(int i=0;i<4;i++)z|=act(m,P[1<<i])<<(4*i);Q.push_back(z);}auto ob=orth(Q);assert(ob.size()==8);auto ss=span(ob);vector<M>g;for(M m:ss)if(rankof[m]==4)g.push_back(m);sort(g.begin(),g.end());long long n=0;for(M x:g)for(M y:g)if(x<y&&y<(x^y)&&rankof[x^y]==4)for(M z:g)if(y<z&&z<(x^z)&&z<(y^z)&&z<(x^y^z)&&rankof[x^z]==4&&rankof[y^z]==4&&rankof[x^y^z]==4)n++;classes++;nonzero+=(n>0);total+=n;maxr=max(maxr,n);}cout<<"classes "<<classes<<" nonzero "<<nonzero<<" raw R trace-rank-zero "<<total<<" max "<<maxr<<"\n";}
