#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdio>
#include <cstdint>
#include <map>
#include <set>
#include <vector>
using namespace std;using U=uint16_t;
int ev(U a,int x,int n){int z=0;for(int j=0;j<n;j++)if(x>>j&1)z^=(a>>(n*j))&((1<<n)-1);return z;}
U mm(U a,U b,int n){U z=0;for(int j=0;j<n;j++)z|=ev(a,(b>>(n*j))&((1<<n)-1),n)<<(n*j);return z;}
U tr(U a,int n){U z=0;for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(a>>(n*i+j)&1)z|=1<<(n*j+i);return z;}
U ker[512],lker[512],iv[512];int rk[512];vector<U> gl;
const U I=0x111;using S=array<U,16>;using B=array<U,32>;
set<S> normalized;
void search(int d,int prev,array<int,8>& t){if(d==3){S s{};U k=0,l=0;for(int i=0;i<8;i++){s[2*i]=t[i]<<1;s[2*i+1]=s[2*i]^I;}sort(s.begin(),s.end());for(U m:s)if(m){if(rk[m]<2||(k&ker[m])||(l&lker[m]))return;k|=ker[m];l|=lker[m];}if(k!=254||l!=254)return;normalized.insert(s);return;}for(int p=prev+1;p<=5+d;p++){bool ok=true;for(int i=0;i<(1<<d);i++)if(t[i]>>p&1){ok=false;break;}if(!ok)continue;for(int tail=0;tail<(1<<(7-p));tail++){int v=(1<<p)|(tail<<(p+1));for(int i=0;i<(1<<d);i++)t[i+(1<<d)]=t[i]^v;search(d+1,p,t);}}}
U make(U m,int a,int b){U z=b<<1;for(int j=0;j<3;j++)z|=(((a>>j)&1)|(((m>>(3*j))&7)<<1))<<(4*(j+1));return z;}
U L4(U l,int u){U z=1;for(int j=0;j<3;j++)z|=(((u>>j)&1)|(((l>>(3*j))&7)<<1))<<(4*(j+1));return z;}
U R4(U r,int v){U z=1|(v<<1);for(int j=0;j<3;j++)z|=(((r>>(3*j))&7)<<1)<<(4*(j+1));return z;}
int main(){for(int m=0;m<512;m++){for(int x=1;x<8;x++){if(!ev(m,x,3))ker[m]|=1<<x;if(!ev(tr(m,3),x,3))lker[m]|=1<<x;}rk[m]=3-__builtin_ctz(1+__builtin_popcount(ker[m]));if(rk[m]==3){gl.push_back(m);for(int j=0;j<3;j++)for(int x=1;x<8;x++)if(ev(m,x,3)==1<<j)iv[m]|=x<<(3*j);}}
 array<int,8> t{};search(0,-1,t);printf("normalized M %zu\n",normalized.size());int mclass=0,bclass=0;FILE *f=fopen("rank1reps.txt","w"),*gout=fopen("rank1stab.txt","w");assert(f&&gout);
 while(!normalized.empty()){S s=*normalized.begin();int cnt=0;vector<pair<U,U>> stab;for(U a:s)if(rk[a]==3)for(U g:gl){U h=mm(iv[a],iv[g],3);S q=s;for(U &m:q)m=mm(mm(g,m,3),h,3);sort(q.begin(),q.end());cnt+=normalized.erase(q);if(q==s)stab.push_back({g,h});}assert(cnt*stab.size()==8*168);vector<U> ss{0};for(U m:s)if(find(ss.begin(),ss.end(),m)==ss.end()){int n=ss.size();for(int i=0;i<n;i++)ss.push_back(ss[i]^m);}assert(ss.size()==16);
 vector<array<int,16>> rows,cols;for(int code=0;code<4096;code++){array<int,16> x{};for(int i=1;i<16;i++)x[i]=x[i&(i-1)]^((code>>(3*__builtin_ctz(i)))&7);bool ra=true,cb=true;int seenr=0,seenc=0;for(int i=1;i<16;i++){U m=ss[i];if(rk[m]==2){int p=__builtin_ctz(ker[m]),l=__builtin_ctz(lker[m]);if(!__builtin_parity(x[i]&p))ra=false;if(!__builtin_parity(x[i]&l))cb=false;}else{int r=ev(tr(iv[m],3),x[i],3),c=ev(iv[m],x[i],3);if(seenr>>r&1)ra=false;if(seenc>>c&1)cb=false;seenr|=1<<r;seenc|=1<<c;}}if(ra)rows.push_back(x);if(cb)cols.push_back(x);}
 set<B> codes;for(auto&a:rows)for(auto&b:cols){B z{};for(int i=0;i<16;i++){z[2*i]=make(ss[i],a[i],b[i]);z[2*i+1]=z[2*i]^1;}sort(z.begin(),z.end());codes.insert(z);}printf("M class %d orbit %d stab %zu row maps %zu col maps %zu B %zu\n",mclass++,cnt,stab.size(),rows.size(),cols.size(),codes.size());
 vector<pair<U,U>> grp;for(auto[l,r]:stab)for(int u=0;u<8;u++)for(int v=0;v<8;v++)grp.push_back({L4(l,u),R4(r,v)});while(!codes.empty()){B z=*codes.begin();int n=0;vector<pair<U,U>> bst;for(auto[l,r]:grp){B q=z;for(U&m:q)m=mm(mm(l,m,4),r,4);sort(q.begin(),q.end());n+=codes.erase(q);if(q==z)bst.push_back({l,r});}assert(n*bst.size()==grp.size());printf("B class %d orbit %d stab %zu\n",bclass,n,bst.size());fprintf(f,"%d %d %zu",bclass,n,bst.size());for(U m:z)fprintf(f," %u",m);puts("");fprintf(f,"\n");fprintf(gout,"%d %zu",bclass,bst.size());for(auto[l,r]:bst)fprintf(gout," %u %u",l,r);fprintf(gout,"\n");bclass++;}}
 fclose(f);fclose(gout);printf("M orbits %d B orbits %d\n",mclass,bclass);
}
