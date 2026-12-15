#define main dag24_main
#include "hall_dag24.cpp"
#undef main
// Degree-histogram support without an SCC assumption.  The h mark graph is fixed.
// A_t*B + M*W_t shares the base residue among all mark cliques, where
// M=sum_t c_t A_t.  Lower bounds retain the common K-neighbor count jointly
// in the base and mark term for every row subset, rather than bounding separately.
const I INF=INT64_MAX/1024;int chooseN[9][9];
struct HType{vector<int> n,deg,rad,stride,sizes,idx,mult;int N;V approx{};D sorted{};};
struct Env{
 int q,p,h,Uv;vector<array<int,3>> ints;int id[9][9][9]{};vector<V> dirs;
 Env(int q0):q(q0),p(12-q),h(11-q),Uv((p+1)*(q+1)){
  for(int s=0;s<=q;s++)for(int lo=0;lo<=q-s;lo++)for(int hi=lo;hi<=q-s;hi++){id[s][lo][hi]=ints.size();ints.push_back({s,lo,hi});}
  for(double r:{(sqrt(5.)-1)/2,(sqrt(5.)+1)/2})for(int a=0;a<32;a++){double t=acos(-1.)*a/16;dirs.push_back({I(round(1000*cos(t))),I(round(1000*sin(t)*r)),I(round(-1000*cos(t)*r*r)),I(round(-1000*sin(t)*r*r*r))});}
 }
 HType histogram(D d){HType H;H.sorted=d;for(int i=0;i<q;i++){if(H.deg.empty()||d[i]!=H.deg.back()){H.deg.push_back(d[i]);H.n.push_back(1);}else H.n.back()++;}H.N=1;for(int c:H.n){H.rad.push_back(c+1);H.stride.push_back(H.N);H.N*=c+1;}H.sizes.resize(H.N);H.idx.resize(H.N);H.mult.resize(H.N);
  for(int j=0;j<H.N;j++){int s=0,lo=0,hi=q,mu=1;double pr=1;for(int a=0;a<(int)H.n.size();a++){int c=j/H.stride[a]%H.rad[a];s+=c;lo+=c*H.deg[a];if(c)hi=min(hi,H.deg[a]);mu*=chooseN[H.n[a]][c];for(int i=0;i<c;i++)pr*=double(H.deg[a])/(q-1);}lo=max(0,lo-(s-1)*q);hi=min(hi,q-s);if(!s)lo=hi=q;assert(lo<=hi);H.sizes[j]=s;H.idx[j]=id[s][lo][hi];H.mult[j]=mu;int k=max(lo,min(hi,int(round((q-s)*pr))));for(int a=0;a<4;a++)H.approx[a]+=I(mu)*T[s][p+k][a];}return H;
 }
 vector<HType> histograms(){vector<HType> ret;D d{};auto rec=[&](auto&&self,int i,int lo)->void{if(i==q){ret.push_back(histogram(d));return;}for(int k=lo;k<q;k++){d[i]=k;self(self,i+1,k);}};rec(rec,0,0);return ret;}
 struct Pre{vector<I>b[5],j[5];};
 Pre pre(const Profile&P,const vector<int>&w,V L){Pre a;int M=0;for(int t=1;t<=h;t++)M+=P.cnt[t]*w[t-1];assert(M>0);int N=ints.size();for(int t=1;t<=h;t++)if(P.cnt[t]){a.b[t].assign(N,INF);a.j[t].assign(N*Uv,INF);I exact[9][9][6][9];I base[9][9];for(int s=0;s<=q;s++)for(int k=0;k<=q-s;k++){base[s][k]=I(w[t-1])*dot(L,T[s][p+k]);for(int u=0;u<=p;u++)for(int v=0;v<=q;v++){I mn=INF;for(int z=max(0,k+v-q);z<=min({k,v,12-t-s-u});z++)mn=min(mn,I(M)*dot(L,T[s+t][z+u])+base[s][k]);exact[s][k][u][v]=mn;}}
   for(int a0=0;a0<N;a0++){auto [s,lo,hi]=ints[a0];for(int k=lo;k<=hi;k++){a.b[t][a0]=min(a.b[t][a0],base[s][k]);for(int u=0;u<=p;u++)for(int v=0;v<=q;v++){int uv=u*(q+1)+v;a.j[t][a0*Uv+uv]=min(a.j[t][a0*Uv+uv],exact[s][k][u][v]);}}}
  }return a;}
 // Binomial zeta: multiplicity of each row-subset type within a link A.
 void zeta(const HType&H,vector<I>&v,vector<unsigned char>&bad)const{for(int j=0;j<(int)H.n.size();j++){int stride=H.stride[j],rad=H.rad[j],step=stride*rad;for(int b=0;b<H.N;b+=step)for(int c=0;c<stride;c++){I x[9];unsigned char z[9];for(int s=0;s<rad;s++){x[s]=v[b+c+s*stride];z[s]=bad[b+c+s*stride];}for(int a=0;a<rad;a++){I sum=0;unsigned char inv=0;for(int s=0;s<=a;s++){sum+=I(chooseN[a][s])*x[s];inv|=z[s];}v[b+c+a*stride]=sum;bad[b+c+a*stride]=inv;}}}}
 // Return strict positive margin if a histogram/profile is impossible.
 I bound(const HType&H,const Profile&P,const Conditional&C,const Pre&a,bool conditional=false){int N=H.N;vector<I> W[5];I M[5]{};for(int t=1;t<=h;t++)if(P.cnt[t]){W[t].assign(Uv*N,INF);M[t]=INF;I baseline=0;for(int j=0;j<N;j++)baseline+=I(H.mult[j])*a.b[t][H.idx[j]];vector<I> v(N);vector<unsigned char>bad(N);for(int u=0;u<=p;u++)for(int k=0;k<=q&&u+k+t<=12;k++){int uv=u*(q+1)+k;for(int j=0;j<N;j++){I b=a.j[t][H.idx[j]*Uv+uv];bad[j]=b==INF;v[j]=bad[j]?0:b-a.b[t][H.idx[j]];}zeta(H,v,bad);for(int j=0;j<N;j++)if(!bad[j]&&H.sizes[j]+t<=q){I z=baseline+v[j];W[t][uv*N+j]=z;M[t]=min(M[t],z);}}}
  I lower=0;for(int t=1;t<=h;t++)if(P.cnt[t])lower+=I(P.cnt[t])*M[t];if(lower>0)return 12*lower;
  for(int t=2;t<=h;t++)if(P.cnt[t]){auto&v=W[t];for(int uv=0;uv<Uv;uv++)for(int j=0;j<(int)H.n.size();j++)for(int x=0;x<N;x++)if(x/H.stride[j]%H.rad[j])v[uv*N+x]=min(v[uv*N+x],v[uv*N+x-H.stride[j]]);for(int u=0;u<=p;u++)for(int k=1;k<=q;k++)for(int j=0;j<N;j++)v[(u*(q+1)+k)*N+j]=min(v[(u*(q+1)+k)*N+j],v[(u*(q+1)+k-1)*N+j]);if(!conditional)for(int u=1;u<=p;u++)for(int k=0;k<=q;k++)for(int j=0;j<N;j++)v[(u*(q+1)+k)*N+j]=min(v[(u*(q+1)+k)*N+j],v[((u-1)*(q+1)+k)*N+j]);}
  if(conditional){vector<I> best(C.ty.size(),INF);int nn=(q+1)*N;for(int i=0;i<(int)C.ty.size();i++){auto c=C.ty[i];for(int x=0;x<nn;x++){I v=W[1][c[0]*nn+x];if(v==INF)continue;I z=12*v;bool ok=true;for(int t=2;t<=h;t++)for(int k=0;k<=p;k++)if(c[1+6*(t-2)+k]){I w=W[t][k*nn+x];if(w==INF){ok=false;break;}z+=I(12/t)*c[1+6*(t-2)+k]*w;}if(ok)best[i]=min(best[i],z);}}
   I ans=INF;for(auto&m:C.mult){I v=0;bool ok=true;for(int i:m){if(best[i]==INF){ok=false;break;}v+=best[i];}if(ok)ans=min(ans,v);}return ans==INF?1:ans;}
  lower=0;for(int j=0;j<h;){int k=j+1;while(k<h&&P.c[j]==P.c[k])k++;auto c=P.c[j];I m=INF;for(int x=0;x<Uv*N;x++)if(W[1][x]!=INF){I v=12*W[1][x];bool ok=true;for(int t=2;t<=h;t++)if(c[t]){if(W[t][x]==INF){ok=false;break;}v+=I(12/t)*c[t]*W[t][x];}if(ok)m=min(m,v);}if(m==INF)return 1;lower+=(k-j)*m;j=k;}return lower;
 }
};
int main(int argc,char**argv){init();assert(argc>=3);int q=atoi(argv[1]),profile=atoi(argv[2]);int mode=argc>3?atoi(argv[3]):0;for(int a=0;a<=8;a++){chooseN[a][0]=chooseN[a][a]=1;for(int b=1;b<a;b++)chooseN[a][b]=chooseN[a-1][b-1]+chooseN[a-1][b];}Env E(q);auto P=profiles(11-q);assert(profile>=0&&profile<(int)P.size());auto &p=P[profile];auto C=conditioned(p,12-q,11-q);auto H=E.histograms();int h=11-q;vector<vector<int>>weights;vector<int>w(h);w[0]=1;weights.push_back(w);fill(w.begin(),w.end(),1);weights.push_back(w);for(int i=0;i<h;i++)w[i]=i+1;weights.push_back(w);vector<vector<Env::Pre>> a(weights.size());for(int j=0;j<(int)weights.size();j++)for(V L:E.dirs)a[j].push_back(E.pre(p,weights[j],L));
 I gap=INT64_MAX;int closed=0,rooted=0;vector<int>open;for(int i=0;i<(int)H.size();i++){auto &v=H[i];vector<int>order;for(int j=0;j<2;j++){int d=0;for(int k=1;k<32;k++)if(dot(v.approx,E.dirs[32*j+k])>dot(v.approx,E.dirs[32*j+d]))d=k;for(int a:{0,-1,1,-2,2,-3,3})order.push_back(32*j+((d+a+32)%32));}if(mode){for(int j=0;j<64;j++)if(find(order.begin(),order.end(),j)==order.end())order.push_back(j);}
  bool ok=false;for(int j=0;j<(int)weights.size()&&!ok;j++)for(int d:order){I g=E.bound(v,p,C,a[j][d],false);if(g>0){gap=min(gap,g);cout<<"CLOSED "<<i<<" "<<j<<" "<<d<<" "<<g;for(int x=0;x<q;x++)cout<<" "<<v.sorted[x];cout<<"\n";ok=true;break;}}
  if(ok)closed++;else open.push_back(i);if((i+1)%100==0)cerr<<"PROGRESS "<<q<<" "<<profile<<" "<<i+1<<" closed="<<closed<<"\n";
 }
 cout<<"DEGREE DONE "<<q<<" "<<profile<<" total="<<H.size()<<" closed="<<closed<<" open="<<open.size()<<" min="<<gap<<endl;}
