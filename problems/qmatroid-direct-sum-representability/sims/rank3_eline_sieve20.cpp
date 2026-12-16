// Exact E=F125-line restriction census for the 216 relation-plane types.
#define RANK3_HIGH_SYM_LIBRARY
#include "rank3_highsym20.cpp"
using EV=array<int,3>; using EM=array<array<int,4>,3>;using E4=array<array<int,4>,4>;
int esub(int a,int b){return ad[a][ne[b]];}
int edet3(array<int,3>a,array<int,3>b,array<int,3>c){return ad[esub(mu[a[0]][esub(mu[b[1]][c[2]],mu[b[2]][c[1]])],mu[a[1]][esub(mu[b[0]][c[2]],mu[b[2]][c[0]])])][mu[a[2]][esub(mu[b[0]][c[1]],mu[b[1]][c[0]])]];}
array<int,4> evminors(const EM&a){array<int,4>v{};for(int j=0;j<4;j++){array<EV,3>m{};for(int i=0;i<3;i++){int k=0;for(int h=0;h<4;h++)if(h!=j)m[i][k++]=a[i][h];}v[j]=edet3(m[0],m[1],m[2]);if(j%2)v[j]=ne[v[j]];}return v;}
EM swapped(rel::M p,EV s){EM m{};for(int i=0;i<3;i++){auto r=i==0?rel::X:i==1?rel::Y:p;for(int j=0;j<4;j++)for(int k=0;k<3;k++)m[i][j]=ad[m[i][j]][mu[s[k]][r[4*k+j]]];}return m;}
EM combine(const EM&a,const EM&b,int t){EM c;for(int i=0;i<3;i++)for(int j=0;j<4;j++)c[i][j]=ad[a[i][j]][mu[b[i][j]][t]];return c;}
E4 coeff(rel::M p,int a,int b){EM u=swapped(p,{ne[a],1,0}),v=swapped(p,{ne[b],0,1});auto v0=evminors(u),v3=evminors(v),v1=evminors(combine(u,v,1)),v2=evminors(combine(u,v,2));E4 c{};for(int i=0;i<4;i++){int A=esub(esub(v1[i],v0[i]),v3[i]),B=esub(esub(v2[i],v0[i]),mu[3][v3[i]]);int C=mu[3][esub(B,mu[2][A])];c[0][i]=v0[i];c[1][i]=esub(A,C);c[2][i]=C;c[3][i]=v3[i];}return c;}
int erref(E4 &m){int r=0;for(int j=0;j<4;j++){int k=r;while(k<4&&!m[k][j])k++;if(k==4)continue;swap(m[k],m[r]);int z=iv[m[r][j]];for(int h=j;h<4;h++)m[r][h]=mu[m[r][h]][z];for(k=0;k<4;k++)if(k!=r){int w=m[k][j];for(int h=j;h<4;h++)m[k][h]=esub(m[k][h],mu[w][m[r][h]]);}r++;}return r;}
array<int,4> null1(const E4&m){array<int,4> b{};vector<int> piv;for(int i=0;i<3;i++){int j=0;while(j<4&&!m[i][j])j++;assert(j<4);piv.push_back(j);}int j=0;while(find(piv.begin(),piv.end(),j)!=piv.end())j++;assert(j<4);b[j]=1;for(int i=0;i<3;i++)b[piv[i]]=ne[m[i][j]];return b;}
int fspan(array<int,4> b){rel::B4 m{};for(int j=0;j<4;j++)for(int i=0;i<3;i++){m[4*i+j]=b[j]%5;b[j]/=5;}return rel::rank4(m);}
int fnull(array<int,4>b){int out=-1;for(int z:pp4){int s=0,t=z;for(int j=0;j<4;j++){s=ad[s][mu[b[j]][t%5]];t/=5;}if(!s){assert(out==-1);out=z;}}assert(out>0);return out;}
int nrank(rel::M p,int z){rel::B4 m{};for(int j=0;j<3;j++){auto r=j==0?rel::X:j==1?rel::Y:p;for(int i=0;i<3;i++){int s=0,t=z;for(int h=0;h<4;h++){s+=r[4*i+h]*(t%5);t/=5;}m[4*i+j]=s%5;}}return rel::rank4(m);}
int main(){initfield();initplanes();vector<pair<int,int>> lines;for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)if(fspan({1,a,b,0})==3)lines.emplace_back(a,b);assert(lines.size()==12000);
 string line;long long all=0;array<long long,7> total{};map<array<int,7>,int> hist;
 while(getline(cin,line)){stringstream ss(line);int code,marked,pure,quad,common;string extra;if(!(ss>>code>>marked>>pure>>quad>>common)||ss>>extra)continue;auto p=rel::decode(code);array<int,7> ct{};
 for(auto [a,b]:lines){auto c=coeff(p,a,b);int r=erref(c);assert(r>=1&&r<=4);if(r==4){ct[0]++;continue;}if(r==2){ct[5]++;continue;}if(r==1){ct[6]++;continue;}auto beta=null1(c);int k=fspan(beta);assert(k>=1&&k<=3);if(k==1){ct[1]++;continue;}if(k==2){ct[2]++;continue;}int nr=nrank(p,fnull(beta));assert(nr>=1&&nr<=3);if(nr==3)ct[3]++;else {assert(nr==1);ct[4]++;}
 }
 assert(accumulate(ct.begin(),ct.end(),0)==12000);for(int i=0;i<7;i++)total[i]+=ct[i];hist[ct]++;all++;cout<<code;for(int x:ct)cout<<" "<<x;cout<<endl;}
 assert(all==216);cout<<"TOTAL";for(auto x:total)cout<<" "<<x;cout<<endl;cout<<"HISTOGRAM\n";for(auto [k,v]:hist){for(int x:k)cout<<x<<" ";cout<<": "<<v<<endl;}}
