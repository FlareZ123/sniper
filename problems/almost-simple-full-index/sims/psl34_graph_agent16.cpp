#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <queue>
#include <vector>
using namespace std;
using Mat=uint32_t;
const int N=1<<18;
int mul[4][4],iv[4];
int at(Mat a,int i,int j){return (a>>(2*(3*i+j)))&3;}
void put(Mat &a,int i,int j,int x){int k=2*(3*i+j);a=(a&~(3u<<k))|(Mat(x)<<k);}
Mat ident(){Mat a=0;for(int i=0;i<3;i++)put(a,i,i,1);return a;}
Mat scale(Mat a,int s){Mat b=0;for(int i=0;i<3;i++)for(int j=0;j<3;j++)put(b,i,j,mul[at(a,i,j)][s]);return b;}
Mat canonical(Mat a){for(int i=0;i<9;i++){int x=(a>>(2*i))&3;if(x)return scale(a,iv[x]);}assert(false);return 0;}
Mat product(Mat a,Mat b){Mat c=0;for(int i=0;i<3;i++)for(int j=0;j<3;j++){int x=0;for(int k=0;k<3;k++)x^=mul[at(a,i,k)][at(b,k,j)];put(c,i,j,x);}return c;}
int minor2(Mat a,int i,int j){int r[2],c[2],u=0,v=0;for(int k=0;k<3;k++){if(k!=i)r[u++]=k;if(k!=j)c[v++]=k;}return mul[at(a,r[0],c[0])][at(a,r[1],c[1])]^mul[at(a,r[0],c[1])][at(a,r[1],c[0])];}
int det(Mat a){int x=0;for(int j=0;j<3;j++)x^=mul[at(a,0,j)][minor2(a,0,j)];return x;}
Mat inverse(Mat a){int d=det(a);assert(d);Mat b=0;for(int i=0;i<3;i++)for(int j=0;j<3;j++)put(b,i,j,mul[minor2(a,j,i)][iv[d]]);return b;}
Mat phi(Mat a,int bits){if(bits&1){Mat b=0;for(int i=0;i<3;i++)for(int j=0;j<3;j++){int x=at(a,i,j);put(b,i,j,mul[x][x]);}a=b;}if(bits&2){Mat b=0;int d=det(a);assert(d);for(int i=0;i<3;i++)for(int j=0;j<3;j++)put(b,i,j,mul[minor2(a,i,j)][iv[d]]);a=b;}return canonical(a);}
int main(){for(int a=0;a<4;a++)for(int b=0;b<4;b++){int v=0;for(int i=0;i<2;i++)if((b>>i)&1)v^=a<<i;if(v&4)v^=7;mul[a][b]=v;}for(int a=1;a<4;a++)for(int b=1;b<4;b++)if(mul[a][b]==1)iv[a]=b;
vector<Mat> pgl,psl;for(Mat a=1;a<N;a++){int d=det(a);if(d&&canonical(a)==a){pgl.push_back(a);if(d==1)psl.push_back(a);}}assert(pgl.size()==60480&&psl.size()==20160);
for(bool full:{false,true}){auto &base=full?pgl:psl;vector<Mat> gens;for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(i!=j)for(int a:{1,2}){Mat g=ident();put(g,i,j,a);gens.push_back(canonical(g));}if(full){Mat d=ident();put(d,0,0,2);gens.push_back(canonical(d));}
array<vector<Mat>,4> invphi;for(int s=0;s<4;s++)for(Mat g:gens)invphi[s].push_back(phi(inverse(g),s));
for(int mask:{1,2,3,4,8}){ // pure field, pure graph, both, coupled involution, no outer
 vector<int> outer;for(int s=0;s<4;s++)if((mask==1&&(s&2)==0)||(mask==2&&(s&1)==0)||mask==3||(mask==4&&(s==0||s==3))||(mask==8&&s==0))outer.push_back(s);
 int order=int(base.size()*outer.size()),gcd=0,classes=0,total=0;vector<char> seen(4*N);for(int s:outer)for(Mat a:base){int key=s*N+a;if(seen[key])continue;vector<Mat> todo{a};seen[key]=1;for(size_t h=0;h<todo.size();h++){Mat x=todo[h];auto visit=[&](Mat y){assert(y<N);if(!seen[s*N+y]){seen[s*N+y]=1;todo.push_back(y);}};for(size_t i=0;i<gens.size();i++)visit(canonical(product(product(gens[i],x),invphi[s][i])));for(int z:outer)visit(phi(x,z));}
 assert(order%todo.size()==0);gcd=std::gcd(gcd,order/int(todo.size()));classes++;total+=todo.size();}
 assert(total==order);cout<<(full?"PGL":"PSL")<<" outer_mask="<<mask<<" order="<<order<<" classes="<<classes<<" D="<<gcd<<"\n";
 if(!full&&mask==3)assert(gcd==2);if(full)assert(gcd==1);if(!full&&mask!=3)assert(gcd==1);
 }
}
}
