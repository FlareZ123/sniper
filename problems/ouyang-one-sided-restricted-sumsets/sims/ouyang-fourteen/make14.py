from pathlib import Path
s=Path('wide13.cpp').read_text()
s=s.replace('N=13,MAXP=513,MAXR=20,M=1000000,LCM=27720','N=14,MAXP=897,MAXR=21,M=1000000,LCM=360360')
s=s.replace('p>=67&&p<MAXP','p>=43&&p<MAXP').replace('cos512.txt','cos896.txt')
s=s.replace('if(!NP(r,m)||!NP(r,min(c,x)))continue;', '''if(!NP(r,m)||!NP(r,min(c,x)))continue;
  if(p>256 && (r<=17 || (r==19&&p>512) || (r>=20&&p>288)))continue;
  if(4LL*r*(m-4)>2LL*x*(x-1)-N*(N-1))continue;''')
s=s.replace('ll apNodes,freeNodes;int oldp;', 'll apNodes,freeNodes,nTransfer;int oldp;')
pos=s.index('void leaf(S B,int r)')
s=s[:pos]+r'''
// A parallelogram of B induces the symmetric edge u_h+v_d >= N-4.
// First lower each variable using the Pollard prefix envelope on its neighbors;
// then apply budgets and a matching lower bound to the residual requirements.
int gd[MAXR],gw[MAXR],gindex[MAXP],prefA[MAXR+1],prefX[MAXR+1];
U adj[MAXR];
void makegraph(const S&B,const int*w,int r){
 int k=0;fill(gindex,gindex+MAXP,-1);
 for(int d=1;d<=half;d++)if(w[d]){gindex[d]=k;gd[k]=d;gw[k]=w[d];adj[k++]=0;}
 assert(k==r);
 for(int i=0;i<r;i++){auto a=points(B&rot(B,p-gd[i]));assert(int(a.size())==gw[i]);for(int j=0;j<int(a.size());j++)for(int l=0;l<j;l++){int h=gindex[cls(a[j]-a[l])];assert(h>=0);adj[i]|=1ULL<<h;}}
 for(int i=0;i<r;i++)for(int j=0;j<r;j++)assert(bool(adj[i]>>j&1)==bool(adj[j]>>i&1));
}
int weightedUpper(int r,const int*lo,const int*hi,int budget){
 int z=0;int left=budget;int cnt[N]={};
 for(int i=0;i<r;i++){if(lo[i]>hi[i])return -1;z+=gw[i]*lo[i];left-=lo[i];cnt[gw[i]]+=hi[i]-lo[i];}
 if(left<0)return -1;
 for(int w=N-1;w>=1;w--){int q=min(cnt[w],left);z+=w*q;left-=q;}return z;
}
// Exact maximum-weight bipartite matching by the Hungarian algorithm,
// with zero weights on absent or already covered edges.
int matchingBound(int r,const int*la,const int*lx){
 int u[MAXR+1]={},v[MAXR+1]={},pa[MAXR+1]={},way[MAXR+1]={};
 for(int i=1;i<=r;i++){pa[0]=i;int j0=0,minv[MAXR+1];fill(minv,minv+r+1,1000000);bool used[MAXR+1]={};do{
  used[j0]=true;int i0=pa[j0],delta=1000000,j1=0;
  for(int j=1;j<=r;j++)if(!used[j]){int cost= (adj[i0-1]>>(j-1)&1)?-max(0,N-4-lx[i0-1]-la[j-1]):0;int cur=cost-u[i0]-v[j];if(cur<minv[j])minv[j]=cur,way[j]=j0;if(minv[j]<delta)delta=minv[j],j1=j;}
  for(int j=0;j<=r;j++)if(used[j])u[pa[j]]+=delta,v[j]-=delta;else minv[j]-=delta;j0=j1;
 }while(pa[j0]);do{int j1=way[j0];pa[j0]=pa[j1];j0=j1;}while(j0);}
 return v[0];
}
bool transfer(const Case&q){
 int r=q.r,H=N-4,LA=q.m-N+2,LX=q.m-2;
 int ka=b2(q.m)-r*LA-(half-r)*max(0,2*q.m-p),kx=q.K;
 if(ka<0||kx<0)return false;
 int ua[MAXR],ux[MAXR],va[MAXR],vx[MAXR];
 prefA[0]=prefX[0]=0;for(int i=0;i<r;i++){prefA[i+1]=prefA[i]+q.zA[i]-LA;prefX[i+1]=prefX[i]+q.zX[i]-LX;}
 for(int i=0;i<r;i++){int d=pop(adj[i]);ua[i]=max(0,max(0,2*q.m-p)-LA);ux[i]=max(0,(gw[i]-3)/2);ux[i]=max(ux[i],max(0,2*q.x-p)-LX);if(d){ua[i]=max(ua[i],H-prefX[d]/d);ux[i]=max(ux[i],H-prefA[d]/d);}va[i]=q.zA[0]-LA;vx[i]=q.zX[0]-LX;}
 bool change=true;int suma=0,sumx=0;
 while(change){change=false;suma=accumulate(ua,ua+r,0);sumx=accumulate(ux,ux+r,0);if(suma>ka||sumx>kx)return false;
  for(int i=0;i<r;i++){va[i]=min(va[i],ka-suma+ua[i]);vx[i]=min(vx[i],kx-sumx+ux[i]);if(va[i]<ua[i]||vx[i]<ux[i])return false;}
  for(int i=0;i<r;i++)for(U bits=adj[i];bits;bits&=bits-1){int j=bit(bits);int aa=H-vx[i],xx=H-va[j];if(aa>ua[j])ua[j]=aa,change=true;if(xx>ux[i])ux[i]=xx,change=true;}
 }
 if(weightedUpper(r,ua,va,ka)<q.loA-LA*b2(N)||weightedUpper(r,ux,vx,kx)<q.loX-LX*b2(N))return false;
 if(matchingBound(r,ua,ux)>ka+kx-suma-sumx)return false;
 return true;
}
''' +s[pos:]
s=s.replace('weights=hist(B,w);auto [span,minB]=minspan(B);','weights=hist(B,w);makegraph(B,w,r);v.erase(remove_if(v.begin(),v.end(),[](auto q){return !transfer(*q);}),v.end());if(v.empty())return;nTransfer++;auto [span,minB]=minspan(B);')
s=s.replace('nPruneEnergy=apNodes=freeNodes=0','nPruneEnergy=apNodes=freeNodes=nTransfer=0')
s=s.replace('<<" span="<<nSpan','<<" transfer="<<nTransfer<<" span="<<nSpan')
Path('wide14.cpp').write_text(s)
