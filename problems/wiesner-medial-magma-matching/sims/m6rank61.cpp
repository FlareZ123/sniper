#include <bits/stdc++.h>
using namespace std;using U=uint64_t;using H=array<int,6>;using Bits=vector<U>;constexpr int m=6,INF=100000;
int n=18,a,R=8,ld,lp,cap,N,W;vector<H>hist;
Bits good[m][243],le[m][19],ge[m][19],hall[1<<m][m+1];int mc[13][6][6][19]; // heavy count h, number of offheavy 1,2, max H
int C2(int x){return x*(x-1)/2;}
void comp(int j,int r,H&h){if(j==m-1){h[j]=r;hist.push_back(h);return;}for(h[j]=0;h[j]<=r;h[j]++)comp(j+1,r-h[j],h);}
void setbit(Bits&b,int i){b[i/64]|=1ULL<<(i%64);}
bool intersects(const Bits&x,const Bits&y){for(int w=0;w<W;w++)if(x[w]&y[w])return true;return false;}
void andeq(Bits&x,const Bits&y){for(int w=0;w<W;w++)x[w]&=y[w];}
int maxH(const Bits&x,int z,int upper){int lo=0,hi=upper;while(lo<hi){int mid=(lo+hi+1)/2;if(intersects(x,ge[z][mid]))lo=mid;else hi=mid-1;}return lo;}
int key(const H&g,int b){int k=0,q=1;for(int z=0;z<m;z++)if(z!=b){k+=q*g[z];q*=3;}return k;}
void prep(){H h{};comp(0,n,h);N=hist.size();W=(N+63)/64;for(int b=0;b<m;b++)for(int k=0;k<243;k++){
 H g{};int x=k,e=0;for(int z=0;z<m;z++)if(z!=b){g[z]=x%3;x/=3;e+=g[z];}g[b]=a-e;good[b][k].assign(W,0);if(g[b]<=2)continue;g[0]+=m;
 for(int i=0;i<N;i++){const H&h=hist[i];if(e==0&&!h[b])continue;int ov=0;for(int z=0;z<m;z++)ov+=min(g[z],h[z]);if(ov>=1&&ov<=R)setbit(good[b][k],i);}}
 for(int z=0;z<m;z++)for(int v=0;v<=n;v++){le[z][v].assign(W,0);ge[z][v].assign(W,0);for(int i=0;i<N;i++){if(hist[i][z]<=v)setbit(le[z][v],i);if(hist[i][z]>=v)setbit(ge[z][v],i);}}
 for(int S=1;S<(1<<m);S++)for(int k=1;k<=m;k++){hall[S][k].assign(W,0);for(int i=0;i<N;i++){int v=0;for(int z=0;z<m;z++)if(S>>z&1)v+=hist[i][z];if(v>=k)setbit(hall[S][k],i);}}
 for(int h=3;h<=a;h++)for(int c1=0;c1<m;c1++)for(int c2=0;c1+c2<m;c2++)for(int upper=0;upper<=n;upper++){
  int L=0;for(int r=0;r<a;r++){vector<int>w={2*(r-ld),2*(r-h)};for(int s=0;s<a;s++)if(s!=r)w.push_back(r+s-lp);for(int i=0;i<c1;i++)w.push_back(2*(r-1));for(int i=0;i<c2;i++)w.push_back(2*(r-2));sort(w.begin(),w.end());int p=0;for(int v:w)p-=min(v,0);int b=INF;for(int u=0;u<=min(upper,(int)w.size());u++){if(u||r>=h)b=min(b,p);if(u<(int)w.size())p+=w[u];}L+=b;}mc[h][c1][c2][upper]=L;}
}
int rankbound(H g[m],const Bits&P,int z){int c1=0,c2=0;for(int b=0;b<m;b++)if(b!=z){c1+=g[b][z]==1;c2+=g[b][z]==2;}int u=maxH(P,z,z==0?R:a+1+c1+c2);return mc[g[z][z]][c1][c2][u];}
int main(int argc,char**argv){ios::sync_with_stdio(false);cin.tie(nullptr);if(argc>1)n=atoi(argv[1]);assert(n==17||n==18);a=n-m;ld=a/m;vector<int>w;for(int i=0;i<a;i++)for(int j=i+1;j<a;j++)w.push_back(i+j);sort(w.begin(),w.end());lp=w[C2(a)/m];int D=m*C2(ld)+(a%m)*ld,P=m*accumulate(w.begin(),w.begin()+C2(a)/m,0)+(C2(a)%m)*lp;cap=R*C2(a)-D-P;prep();cerr<<"n="<<n<<" N="<<N<<" W="<<W<<" cap="<<cap<<" ld="<<ld<<" lp="<<lp<<endl;
 H g[m];long long T=0,star=0,all=0,hallEx=0,empty=0;map<int,long long>total,excluded;Bits P0(W),P1(W);
 while(cin>>g[0][0]){for(int j=1;j<m*m;j++)cin>>g[j/m][j%m];int M=0,mask[m],keys[m];for(int b=0;b<m;b++){mask[b]=0;keys[b]=key(g[b],b);for(int z=0;z<m;z++){M+=C2(g[b][z]);if(g[b][z])mask[b]|=1<<z;}}int S=cap-M;assert(S>=0);T++;total[S]++;
  const U*x0=good[0][keys[0]].data(),*x1=good[1][keys[1]].data(),*x2=good[2][keys[2]].data(),*x3=good[3][keys[3]].data(),*x4=good[4][keys[4]].data(),*x5=good[5][keys[5]].data();
  U nz=0;for(int w=0;w<W;w++){U q=x0[w]&x1[w]&x2[w]&x3[w]&x4[w]&x5[w];P0[w]=q;nz|=q;}
  bool ex=false;if(!nz){empty++;ex=true;}else{int L=rankbound(g,P0,0);if(L>2*S){star++;ex=true;}else{for(int z=1;z<m&&L<=2*S;z++)L+=rankbound(g,P0,z);if(L>2*S){all++;ex=true;}else{
    P1=P0;for(int z=0;z<m;z++){int c=a;for(int b=0;b<m;b++)c+=g[b][z]>0;andeq(P1,le[z][c]);}
    for(int u=1;u<(1<<m)-1;u++){int k=0,v=0;for(int b=0;b<m;b++)if((mask[b]&u)==mask[b]){k++;v|=mask[b];}if(k&&v==u)andeq(P1,hall[u][k]);}
    L=0;for(int z=0;z<m&&L<=2*S;z++)L+=rankbound(g,P1,z);if(L>2*S){hallEx++;ex=true;}
   }}}
  if(ex)excluded[S]++;else{for(int b=0;b<m;b++)for(int z=0;z<m;z++)cout<<g[b][z]<<(b==m-1&&z==m-1?'\n':' ');}
  if(T%100000==0)cerr<<T<<" ex="<<empty+star+all+hallEx<<" star="<<star<<" all="<<all<<" hall="<<hallEx<<" empty="<<empty<<endl;
 }
 cerr<<"FINAL "<<T<<" ex="<<empty+star+all+hallEx<<" star="<<star<<" all="<<all<<" hall="<<hallEx<<" empty="<<empty<<endl;for(auto [s,t]:total)cerr<<s<<":"<<excluded[s]<<"/"<<t<<",";cerr<<endl;
}
