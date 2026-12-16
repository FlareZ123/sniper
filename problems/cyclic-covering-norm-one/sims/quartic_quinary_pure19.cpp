#include <algorithm>
#include <cassert>
#include <iostream>
#include <array>
#include <vector>
using namespace std;using V=vector<int>;
struct FF{
 static constexpr int p=5,n=8,Q=390625,M=Q-1;
 array<int,8> c{3,0,1,3,3,1,2,4};array<int,9> pows;V ex,lg;vector<array<unsigned char,8>> dig;
 FF(){pows[0]=1;for(int i=1;i<=n;i++)pows[i]=pows[i-1]*p;assert(pows[n]==Q);dig.resize(Q);for(int a=0;a<Q;a++){int t=a;for(int j=0;j<n;j++){dig[a][j]=t%5;t/=5;}}lg.assign(Q,-1);ex.resize(M);int x=1;for(int j=0;j<M;j++){assert(x&&lg[x]==-1);ex[j]=x;lg[x]=j;x=times_g(x);}assert(x==1);}
 int add(int a,int b){int z=0;for(int i=0;i<n;i++)z+=((dig[a][i]+dig[b][i])%p)*pows[i];return z;}
 int times_g(int a){int v=a/pows[n-1];int z=0;for(int i=0;i<n;i++){int t=(i?dig[a][i-1]:0)-v*c[i];z+=((t%p+p)%p)*pows[i];}return z;}
 int prod(int a,int b){return a&&b?ex[(lg[a]+lg[b])%M]:0;}
};
int main(){FF F;const int M=F.M,S=M/4,n=313,D=S/n;vector<char> tr(S);vector<V> zs(D);V counts(D);for(int j=0;j<S;j++){int t=0,e=j;for(int k=0;k<8;k++){t=F.add(t,F.ex[e]);e=(1LL*e*5)%M;}if(!t){zs[j%D].push_back(j);tr[j]=1;counts[j%D]++;}}
 V order(D);for(int d=0;d<D;d++)order[d]=d;sort(order.begin(),order.end(),[&](int a,int b){return counts[a]<counts[b];});
 int bestcos=order[0];V Z;for(int j=0;j<n;j++)if(tr[bestcos+D*j])Z.push_back(j);cout<<"trace pattern coset "<<bestcos<<" Z ";for(int j:Z)cout<<j<<",";cout<<endl;
 auto test=[&](int u,int v){int a=F.lg[u]%S,b=v?F.lg[v]%S:0;for(int d:order){bool hit=false;for(int j:zs[d]){int k=j+a;if(k>=S)k-=S;int l=j+b;if(l>=S)l-=S;if(tr[k]&&(!v||tr[l])){hit=true;break;}}if(!hit)return false;}return true;};
 assert(test(5,0));cout<<"codim2 witness 5"<<endl;
 struct Pattern{int i,j,base,count;vector<pair<int,int>> free;};vector<Pattern> patterns;int patid[7][7]={};int total=0;
 for(int i=0;i<7;i++)for(int j=i+1;j<7;j++){Pattern pat{i,j,total,1,{}};for(int l=i+1;l<7;l++)if(l!=j)pat.free.push_back({0,l});for(int l=j+1;l<7;l++)pat.free.push_back({1,l});for(size_t it=0;it<pat.free.size();it++)pat.count*=5;patid[i][j]=patterns.size();patterns.push_back(pat);total+=pat.count;}
 cout<<"normalized total "<<total<<endl;vector<char> seen(total,0);
 const int inv[5]={0,1,3,2,4};
 auto normalize=[&](int a,int b,int c){int A[3][7];int z[3]={a,b,c};for(int i=0;i<3;i++)for(int j=0;j<7;j++)A[i][j]=F.dig[z[i]][j+1];int rows=0,piv[2];for(int j=0;j<7&&rows<2;j++){int k=rows;while(k<3&&!A[k][j])k++;if(k==3)continue;for(int l=0;l<7;l++)swap(A[rows][l],A[k][l]);int t=inv[A[rows][j]];for(int l=j;l<7;l++)A[rows][l]=A[rows][l]*t%5;for(int i=0;i<3;i++)if(i!=rows&&A[i][j]){int c=A[i][j];for(int l=j;l<7;l++)A[i][l]=(A[i][l]+20-c*A[rows][l])%5;}piv[rows++]=j;}assert(rows==2);auto &pat=patterns[patid[piv[0]][piv[1]]];int mask=0,f=1;for(auto [row,l]:pat.free){mask+=A[row][l]*f;f*=5;}return pat.base+mask;};
 int reps=0,all=0;
 for(auto &pat:patterns){for(int mask=0;mask<pat.count;mask++){all++;if(seen[pat.base+mask])continue;reps++;int u=F.pows[pat.i+1],v=F.pows[pat.j+1],t=mask;for(auto [row,l]:pat.free){(row?v:u)+=(t%5)*F.pows[l+1];t/=5;}if(test(u,v)){cerr<<"unexpected COVER "<<u<<","<<v<<endl;return 1;}
 for(int j=0;j<5;j++)for(int k=0;k<5;k++){int a=F.add(1,F.add(F.prod(j,u),F.prod(k,v)));int iv=F.ex[(M-F.lg[a])%M];seen[normalize(iv,F.prod(iv,u),F.prod(iv,v))]=1;}
 for(int k=0;k<5;k++){int a=F.add(u,F.prod(k,v));int iv=F.ex[(M-F.lg[a])%M];seen[normalize(iv,F.prod(iv,u),F.prod(iv,v))]=1;}
 {int iv=F.ex[(M-F.lg[v])%M];seen[normalize(iv,F.prod(iv,u),F.prod(iv,v))]=1;}
 if(reps%100000==0)cout<<"reps "<<reps<<" all "<<all<<endl;
 }cout<<"finished pivots "<<pat.i<<","<<pat.j<<" reps "<<reps<<" all "<<all<<endl;}
 assert(reps==410151&&all==12714681);cout<<"NO PURE COVER reps "<<reps<<" all "<<all<<endl;
}
