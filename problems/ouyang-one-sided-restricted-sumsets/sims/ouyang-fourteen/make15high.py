from pathlib import Path
s=Path('symbol14.cpp').read_text()
s=s.replace('constexpr int N=14,R=19,KMAX=6,PBOUND=512,LMAX=20;', 'constexpr int N=15,KMAX=6,PBOUND=512,LMAX=20;int R;')
s=s.replace('int K,W,limit,partition_id,sl[7],lens[7],run[N],off[N],np;', 'int K,W,limit,partition_id,sl[7],lens[7],run[N],off[N],np;\nlong long testedLines,energyLines,testedPlanes,energyPlanes;int maxLineBound,maxPlaneBound,maxException;')
s=s.replace('if(r>R||r<18||wm!=W||hist[1]!=W)continue;', 'if(r>R||r<22||wm!=W||hist[1]!=W)continue;')
s=s.replace('exShapes++;cout<<p', 'exShapes++;maxException=max(maxException,p);cout<<p')
s=s.replace('void rec(int j,const Key&wedge){',r'''int b2(int a){return a*(a-1)/2;}
int minb2(int s,int k){return k*b2(s/k)+(s%k)*(s/k);}
int energy(const vector<int>&weights,int t,int l,int cap){int pre=0,last=0,z=0,r=weights.size();for(int i=1;i<=r;i++){pre+=max(0,t-i);int u=min({pre,b2(t)-(r-i)*l,i*cap});z+=weights[i-1]*(u-last);last=u;}return z;}
int lastM(const vector<int>&weight){vector<int>w=weight;sort(w.rbegin(),w.rend());int r=w.size(),mmax=r==22?17:15,out=0;if(r<22||r>R)return 0;for(int m=15;m<=mmax;m++){int x=m+11;if(energy(w,m,m-13,14)<minb2(15*(m-1),x)||energy(w,x,m-2,25)<minb2(15*(m-1),m))continue;out=m;}return out;}
void rationalLine(const vector<Key>&pv,const vector<int>&weight){if(weight.size()<22||weight.size()>R)return;testedLines++;int m=lastM(weight);if(!m)return;energyLines++;vector<int>B;int g=0;for(auto&v:pv){B.push_back(v[0]);g=gcd(g,abs(v[0]));}assert(g>0);sort(B.begin(),B.end());int b0=B[0];for(int&b:B)b=(b-b0)/g;int d=B.back();assert(d<257);vector<bool>have(d+1);for(int b:B)have[b]=true;int crude=m*(d-N+2)+2*N-4,extra=0;bool zero=false;for(int gap=1;gap<d;gap++){int F=0;for(int b:B)for(int u=1;u<=gap;u++){int v=b+u-gap-1;F+=(b+u<=d&&have[b+u])||(v>=0&&have[v]);}if(!F){zero=true;break;}extra=max(extra,N*(2*N-4)*gap/F);}int bound=zero?crude:min(crude,m+extra);maxLineBound=max(maxLineBound,bound);if(bound>256){cout<<"LINEBOUND "<<bound<<" r="<<weight.size()<<" w="<<W<<" m="<<m<<" B=";for(int b:B)cout<<b<<',';cout<<'\n'<<flush;}}
void rationalPlane(int j,const vector<Key>&pv,const vector<int>&weight){if(weight.size()<22||weight.size()>R)return;assert(j==K-2);testedPlanes++;int m=lastM(weight);if(!m)return;energyPlanes++;int M=0,len=masks[j+1].size();for(int i=1;i<N;i++)for(int h=0;h<i;h++){Key d=add(pv[i],pv[h],-1,len);int du[KMAX]={};for(int k=0;k<K;k++)for(auto [idx,z]:maps[j+1][k])du[k]+=(z>0?d[idx]:-d[idx]);for(int a=1;a<N;a++)for(int b=0;b<a;b++){int v=(off[a]-off[b])*du[0]+(run[a]?du[run[a]]:0)-(run[b]?du[run[b]]:0);M=max(M,abs(v));}}assert(M>0);int bound=9*M;maxPlaneBound=max(maxPlaneBound,bound);if(bound>256)cout<<"PLANEBOUND "<<bound<<" r="<<weight.size()<<" w="<<W<<" m="<<m<<'\n'<<flush;}
void rec(int j,const Key&wedge){''')
s=s.replace('if(j==K-1){line(pv,classes,unit[0][0]);return;}','if(j==K-1){rationalLine(pv,weight);line(pv,classes,unit[0][0]);return;}')
s=s.replace('int q=classes.size();if(q<=R){good[j]++;assert(K-j<=2);exactPlane++;}', 'int q=classes.size();if(q<22)return;if(q<=R){good[j]++;assert(K-j<=2);exactPlane++;rationalPlane(j,pv,weight);}')
s=s.replace('W=atoi(argv[1]);K=N-W;', 'W=atoi(argv[1]);R=W<13?22:23;K=N-W;')
s=s.replace('<<" exceptions="<<exShapes<<\'\\n\';}', '<<" exceptions="<<exShapes<<" testedLines="<<testedLines<<" energyLines="<<energyLines<<" maxLineBound="<<maxLineBound<<" testedPlanes="<<testedPlanes<<" energyPlanes="<<energyPlanes<<" maxPlaneBound="<<maxPlaneBound<<" maxException="<<maxException<<\'\\n\';}')
# add summary to PASS (the replacement above only matches the final ALL line)
s=s.replace('<<" exactPlane="<<exactPlane<<\'\\n\';return;', '<<" exactPlane="<<exactPlane<<" testedLines="<<testedLines<<" energyLines="<<energyLines<<" maxLineBound="<<maxLineBound<<" testedPlanes="<<testedPlanes<<" energyPlanes="<<energyPlanes<<" maxPlaneBound="<<maxPlaneBound<<" maxException="<<maxException<<\'\\n\';return;')
Path('symbol15high.cpp').write_text(s)
