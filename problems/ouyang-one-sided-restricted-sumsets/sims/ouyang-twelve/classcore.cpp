#include "model.hpp"
using Row=array<int,8>;
const int Q=293; int iv[Q];
int main(int argc,char**argv){for(int i=1;i<Q;i++)iv[i]=inv(i,Q);ifstream f(argv[1]);ofstream o(argv[2]);set<S> M[4],raw[4];map<pair<int,int>,int> counts;int p,D,r,span,n=0;while(f>>p>>D>>r>>span){array<int,9>b,c;for(int&x:b)f>>x;for(int&x:c)f>>x;assert(p==Q);n++;int dim=8-r;assert(dim>=1&&dim<=3);
 if(dim==1){S a;for(int x:c)a.push_back({x,0,0});assert(2*(int)dif(a).size()+1==D&&2*span<Q);M[1].insert(canon1(a));continue;}
 array<int,Q> ii,jj;ii.fill(-1);Row piv[8]={};vector<int> pc;vector<Row> rows,base;
 for(int i=0;i<9;i++)for(int j=0;j<i;j++){int z=b[i]-b[j],u=i,v=j;if(z>Q/2){z=Q-z;swap(u,v);}if(ii[z]<0){ii[z]=u;jj[z]=v;continue;}int aa[9]={};aa[u]++;aa[v]--;aa[ii[z]]--;aa[jj[z]]++;Row row;copy(aa+1,aa+9,row.begin());rows.push_back(row);Row tmp=row;for(int k=0;k<8;k++){tmp[k]=mod(tmp[k],Q);if(!tmp[k])continue;if(piv[k][k]){int z=tmp[k];for(int l=k;l<8;l++)tmp[l]=mod(tmp[l]-z*piv[k][l],Q);}else{int z=iv[tmp[k]];for(int l=k;l<8;l++)piv[k][l]=mod(tmp[l]*z,Q);pc.push_back(k);base.push_back(row);break;}}}
 assert((int)pc.size()==r);vector<int>fc;for(int i=0;i<8;i++)if(!piv[i][i])fc.push_back(i);assert((int)fc.size()==dim);vector<vector<ll>> Pm(r,vector<ll>(r));for(int i=0;i<r;i++)for(int j=0;j<r;j++)Pm[i][j]=base[i][pc[j]];ll de=det(Pm);assert(de&&abs(de)<=(1<<r));S a(9,Z);for(int k=0;k<dim;k++)a[fc[k]+1][k]=de;for(int k=0;k<dim;k++)for(int j=0;j<r;j++){auto pm=Pm;for(int i=0;i<r;i++)pm[i][j]=-base[i][fc[k]];a[pc[j]+1][k]=det(pm);}
 for(auto row:rows){P x=Z;for(int i=0;i<8;i++)x=add(x,mul(a[i+1],row[i]));assert(x==Z);}assert(2*(int)dif(a).size()+1==D);sort(a.begin(),a.end());P z=a[0];for(P& x:a)x=sub(x,z);ll g=0;for(P x:a)g=gcd(g,gcdp(x));assert(g);for(P& x:a)for(ll& v:x)v/=g;
 if(raw[dim].insert(a).second)M[dim].insert(canon(a,dim));if(n%50000==0)cerr<<n<<" models "<<M[1].size()<<" "<<M[2].size()<<" "<<M[3].size()<<" raw "<<raw[2].size()<<" "<<raw[3].size()<<'\n';}
 for(int k=1;k<=3;k++)for(auto&a:M[k]){o<<k;for(P x:a)for(ll v:x)o<<' '<<v;o<<'\n';}cerr<<"total "<<n<<" models "<<M[1].size()<<" "<<M[2].size()<<" "<<M[3].size()<<'\n';}
