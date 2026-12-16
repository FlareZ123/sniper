#pragma once
// F2[C11]/(norm), tensored with F2[t]/(t^11). Retain the full cyclic 11-bit
// representation during multiplication; use red11 to project off the norm.
using TP=array<uint16_t,11>;
uint16_t rot11(uint16_t a,int x){return ((a<<x)|(a>>(11-x)))&2047;}
uint16_t red11(uint16_t a){return (a&(1<<10))?a^2047:a;}
TP tshift(const TP&v,int x,int s){TP a{};for(int u=s;;u=(u-1)&s){for(int j=u;j<11;j++)a[j]^=rot11(v[j-u],x);if(!u)break;}return a;}
TP operator^(TP a,const TP&b){for(int j=0;j<11;j++)a[j]^=b[j];return a;}
using TDP=array<TP,R+1>;
TDP tbuild(const vector<int>&nn,const vector<int>&js){TDP f{};f[0][0]=1;int n=0;for(int i=0;i<nn.size();i++){int x=js[i]%11,s=js[i]%4;for(int j=0;j<nn[i];j++){n++;for(int k=min(R,n);k>0;k--)f[k]=f[k]^tshift(f[k-1],x,s);}}return f;}
TDP tdiv(const TDP&f,int j){TDP a{};a[0]=f[0];for(int k=1;k<=R;k++)a[k]=f[k]^tshift(a[k-1],j%11,j%4);return a;}
TP tcoef(const TDP&f,const vector<int>&j){TP a=f[R-j.size()];for(int i:j)a=tshift(a,i%11,i%4);for(auto&x:a)x=red11(x);return a;}
struct TData{TP f;vector<TP> D;vector<vector<TP>>E;};
TData tdata(const vector<int>&nn,const vector<int>&js){int k=nn.size();auto F=tbuild(nn,js);TData t;t.f=F[R];for(auto&x:t.f)x=red11(x);t.D.resize(k);t.E.assign(k,vector<TP>(k));for(int i=0;i<k;i++){auto fi=tdiv(F,js[i]);t.D[i]=tcoef(fi,{js[i]});assert(t.D[i][0]==0&&t.D[i][1]==0&&t.D[i][2]==0);for(int j=i;j<k;j++){auto fij=tdiv(fi,js[j]);t.E[i][j]=t.E[j][i]=tcoef(fij,{js[i],js[j]});assert(t.E[i][j][0]==0&&t.E[i][j][1]==0);}}return t;}
