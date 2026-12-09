#define main census_main
#include "frob7.cpp"
#undef main
using W=array<int,5>;using Mat=array<W,5>;
W dig5(int a){W v{};for(int i=0;i<5;i++)v[i]=a/pw[i]%7;return v;}
int pack5(W v){int a=0;for(int i=0;i<5;i++)a+=mod(v[i])*pw[i];return a;}
int a5(int a,int b){auto v=dig5(a),w=dig5(b);for(int i=0;i<5;i++)v[i]+=w[i];return pack5(v);}
int m5(int a,int b){auto v=dig5(a),w=dig5(b);int z[9]={};for(int i=0;i<5;i++)for(int j=0;j<5;j++)z[i+j]+=v[i]*w[j];for(int i=8;i>=5;i--){z[i-5]-=3*z[i];z[i-4]-=z[i];}for(int i=0;i<5;i++)v[i]=z[i];return pack5(v);}
int p5(int a,int n){int b=1;while(n){if(n&1)b=m5(a,b);a=m5(a,a);n>>=1;}return b;}
int rank5(Mat A){int r=0;for(int j=0;j<5;j++){int k=r;while(k<5&&!A[k][j])k++;if(k==5)continue;swap(A[r],A[k]);for(int i=r+1;i<5;i++)if(A[i][j]){int c=7-A[i][j]*invp[A[r][j]]%7;for(int k=j;k<5;k++)A[i][k]=(A[i][k]+c*A[r][k])%7;}r++;}return r;}
int main(){initialize();for(int a=1;a<16807;a++)assert(p5(a,16806)==1);vector<int> normal;for(int x=1;x<16807;x++){vector<int>b{x};for(int i=1;i<5;i++)b.push_back(p5(b.back(),7));Mat M{};for(int j=0;j<5;j++){auto v=dig5(b[j]);for(int i=0;i<5;i++)M[i][j]=v[i];}if(rank5(M)==5){normal=b;break;}}assert(normal.size()==5);int tr=0;for(int b:normal)tr=a5(tr,b);assert(tr<7&&tr>0);int s=tr*invp[5]%7;cerr<<"normal alpha "<<normal[0]<<" trace "<<tr<<" scalar "<<s<<endl;
 vector<int> F(16807,-1),Fi(16807,-1);for(int v=0;v<16807;v++){auto d=dig5(v);int x=0,y=0,z=0;for(int i=0;i<5;i++){x=a5(x,m5(d[i],normal[i]));y=(y+s*d[i])%7;z=add(z,mul(d[i],power(7,i)));}int v2=y+7*z;assert(F[x]==-1&&Fi[v2]==-1);F[x]=v2;Fi[v2]=x;}assert(F[1]==1);for(int x=0;x<16807;x++)assert(F[p5(x,7)]==F[x]%7+7*mul(7,F[x]/7));
 vector<P>reps={{10,729,785},{10,930,395},{10,2186,1571},{93,109,1965},{93,1003,1574},{93,1482,1963},{489,193,398},{489,683,1},{489,905,2352},{1585,1471,1966},{1585,1615,395},{1585,1924,397}};
 for(int r=0;r<5;r++){int exp=1;for(int i=0;i<r;i++)exp*=7;vector<int> Li(16807,-1);for(int x=0;x<16807;x++){int y=a5(x,p5(x,exp));assert(Li[y]==-1);Li[y]=x;}vector<int> target;for(int i=0;i<5;i++)for(int j=i;j<5;j++){int x=Fi[pw[i]],y=Fi[pw[j]],z=Li[a5(m5(x,p5(y,exp)),m5(y,p5(x,exp)))];target.push_back(F[z]);}
 cout<<"r="<<r;int hits=0;for(int t=0;t<(int)reps.size();t++)for(int l=1;l<Q;l++){P u=transform(reps[t],l);bool ok=true;int k=0;for(int i=0;i<5&&ok;i++)for(int j=i;j<5;j++)if(prod(u,pw[i],pw[j])!=target[k++]){ok=false;break;}if(ok){cout<<" rep="<<t+1<<" lambda="<<l;hits++;break;}}cout<<endl;assert(hits==1);}
 for(int t=0;t<(int)reps.size();t++){auto u=reps[t];P v={fp[1][u.a],fp[1][u.b],fp[1][u.c]};cout<<"frob "<<t+1<<" -> ";int hits=0;for(int j=0;j<(int)reps.size();j++)for(int l=1;l<Q;l++){auto w=transform(reps[j],l);if(w.a==v.a&&w.b==v.b&&w.c==v.c){cout<<j+1<<"\n";hits++;break;}}assert(hits==1);}
}
