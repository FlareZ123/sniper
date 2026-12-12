#include <bits/stdc++.h>
using namespace std;using ll=long long;
int p,g,m;int pw(int a,int e){int r=1;while(e){if(e&1)r=(ll)r*a%p;a=(ll)a*a%p;e/=2;}return r;}
int main(int argc,char**argv){int i=0,from=argc>1?atoi(argv[1]):0,to=argc>2?atoi(argv[2]):10000000;ll pairs=0,intervals=0;while(cin>>p>>g>>m){if(i<from||i>=to){i++;continue;}i++;vector<int>H;vector<bool>seen(p);for(int x=1;x<p;x++){int h=pw(x,g);if(!seen[h])H.push_back(h),seen[h]=1;}assert(H.size()==m);vector<int>H2(m);for(int j=0;j<m;j++)H2[j]=(ll)H[j]*H[j]%p;fill(seen.begin(),seen.end(),0);ll count=0,t=0;int best=0,aa=0,bb=0,cc=0,nn=0,vv=0;vector<int>Z(m),B(m),A(m);
 for(int b=1;b<p;b++)if(!seen[b]){for(int j=0;j<m;j++)B[j]=(ll)b*H[j]%p,seen[B[j]]=1;fill(A.begin(),A.end(),0);for(int a=1;a<p;a++){count++;ll S=0,Q=0;for(int j=0;j<m;j++){A[j]+=H2[j];if(A[j]>=p)A[j]-=p;int z=A[j]+B[j];if(z>=p)z-=p;Z[j]=z;S+=z;Q+=(ll)z*z;}S*=g;Q*=g;assert(S%p==0&&Q%p==0);int n=S/p;ll q=Q/p;sort(Z.begin(),Z.end(),greater<int>());int c=0,j=0;
 while(true){int nxt=(j==m||Z[j]==0)?p:p-Z[j];assert(nxt>c);t++;ll v=q-(ll)n*n;assert(v>0);int end=n+nxt-c-1;assert(n>=0&&end<p);int h=min(max(p/2,n),end);int kk=(ll)h*(p-h)/v;if(kk>best){best=kk;aa=a;bb=b;cc=c+h-n;nn=h;vv=v;}if(nxt==p)break;int z=Z[j],w=0;while(j<m&&Z[j]==z)j++,w+=g;int d=nxt-c;q+=2LL*d*n+(ll)d*d-(ll)p*w;n+=d-w;c=nxt;}
 }}
 assert(count==(ll)g*(p-1));pairs+=count;intervals+=t;cout<<p<<' '<<g<<' '<<m<<' '<<best<<' '<<aa<<' '<<bb<<' '<<cc<<' '<<nn<<' '<<vv<<' '<<count<<' '<<t<<(best>=2*g+2?" LOW":"")<<'\n';cout.flush();}
 cerr<<"DONE "<<from<<" "<<to<<" pairs "<<pairs<<" intervals "<<intervals<<"\n";
}
