from pathlib import Path
import sys
s=Path(sys.argv[1]).read_text()
s=s.replace('uint64_t visits[7]={}', '''bool countOnly=false;
int shardFrom=0,shardTo=1024,shardID[1024]={};
uint8_t incdp[6][7][1024][31]={};
U incmask[6]={},uu[7]={},up[7]={},pp[7]={};
int digitSum[1024]={};
vector<int> supers[1024];
vector<uint8_t> cat[7];int catV[7],catW[7];
uint64_t visits[7]={}''')
s=s.replace(' H h{};comps(0,19,h,hist);', ''' vector<int> ord0(pat[0].size());iota(ord0.begin(),ord0.end(),0);sort(ord0.begin(),ord0.end(),[](int a,int b){auto&p=pat[0][a];auto&q=pat[0][b];return p.mass!=q.mass?p.mass>q.mass:p.code<q.code;});for(int i=0;i<(int)ord0.size();i++)shardID[pat[0][ord0[i]].code]=i;
 if(countOnly)return;
 H h{};comps(0,19,h,hist);''')
pos=s.index('void makeperms()')
s=s[:pos]+r'''void resourceprep(){
 for(int a=0;a<1024;a++){for(int k=0;k<5;k++)digitSum[a]+=(a>>(2*k))&3;for(int b=0;b<1024;b++){bool ok=true;for(int k=0;k<5;k++)if(((a>>(2*k))&3)>((b>>(2*k))&3)){ok=false;break;}if(ok)supers[a].push_back(b);}}
 for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){U mask=3ULL<<(3*pairid[i][j]);incmask[i]|=mask;incmask[j]|=mask;for(int z=0;z<=6;z++){if(i>=z)uu[z]|=mask;else if(j>=z)up[z]|=mask;else pp[z]|=mask;}}
 for(int v=0;v<6;v++)for(int z=5;z>=0;z--){int best[1024][31];for(auto&row:best)fill(row,row+31,-1);for(auto&p:pat[z]){int a=_pext_u64(p.cost,incmask[v]);int q=capsum(p.cost)-digitSum[a];if(q<=30)best[a][q]=max(best[a][q],p.mass);}for(int a=0;a<1024;a++)for(int q=0;q<=30;q++)if(best[a][q]>=0){int mass=best[a][q];for(int c:supers[a])for(int j=q;j<=30;j++)incdp[v][z][c][j]=max(int(incdp[v][z][c][j]),mass+incdp[v][z+1][c-a][j-q]);}}
 for(int z=0;z<=6;z++){int k=6-z,U=3*bin(k),V=3*k*z,W=3*bin(z);catV[z]=V+1;catW[z]=W+1;int size=(U+1)*(V+1)*(W+1);vector<uint8_t>d(size),nd(size);auto id=[&](int a,int b,int c){return (a*(V+1)+b)*(W+1)+c;};for(int l=0;l<3*k;l++){nd=d;for(int a=0;a<k;a++)for(int b=0;b<=z;b++){int A=bin(a+1),B=(a+1)*b,C=bin(b),m=a+b;if(!m)continue;for(int i=A;i<=U;i++)for(int j=B;j<=V;j++)for(int q=C;q<=W;q++)nd[id(i,j,q)]=max(int(nd[id(i,j,q)]),m+d[id(i-A,j-B,q-C)]);}d.swap(nd);}cat[z]=move(d);}
 cerr<<"RESOURCE DP ready\n";
}
bool resource(int z,int rem,U cap){int a=capsum(cap&uu[z]),b=capsum(cap&up[z]),c=capsum(cap&pp[z]);if(rem>cat[z][(a*catV[z]+b)*catW[z]+c])return false;int total=a+b+c;for(int v=0;v<6;v++){int q=_pext_u64(cap,incmask[v]);if(rem>incdp[v][z][q][total-digitSum[q]])return false;}return true;}
''' +s[pos:]
s=s.replace('canonical++;int x=check();','canonical++;if(countOnly)return;int x=check();')
s=s.replace('if(rem>erem||rem>maxfuture(z,cap))return;', 'if(rem>erem||rem>maxfuture(z,cap)||!resource(z,rem,cap))return;')
s=s.replace('auto&p=pat[z][id];if(!feasible(cap,p.cost))continue;', 'auto&p=pat[z][id];if(z==0&&(shardID[p.code]<shardFrom||shardID[p.code]>=shardTo))continue;if(!feasible(cap,p.cost))continue;')
s=s.replace('if(z==0)makeperms();dfs(z+1,rem-m,nc);for(int i=0;i<6;i++)e[i]-=p.x[i];', 'uint64_t oldC=canonical,oldL=leaves,oldU=unknown;if(z==0)makeperms();dfs(z+1,rem-m,nc);if(z==0)cerr<<"SHARD "<<shardID[p.code]<<" code="<<p.code<<" mass="<<p.mass<<" canonical="<<canonical-oldC<<" cumulative="<<canonical<<" leaves="<<leaves-oldL<<" unresolved="<<unknown-oldU<<"\\n";for(int i=0;i<6;i++)e[i]-=p.x[i];')
s=s.replace('prep();dfs(0,E,3*low);','countOnly=argc>3&&atoi(argv[3]);if(argc>4)shardFrom=atoi(argv[4]);if(argc>5)shardTo=atoi(argv[5]);prep();resourceprep();dfs(0,E,3*low);')
Path(sys.argv[2]).write_text(s)
