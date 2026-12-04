// The existing quadratic replay provides the field, cube, kernel and impulse-response routines.
#define main pure_scalar_quadratic_replay
#include "affine-cube-quadratic-agent69.cpp"
#undef main
long long otested=0,passed=0,ozero=0,olarge=0,nokernel=0;
bool checkfirst(const Model&m, const vector<int>&J,const ZF&z,int firstdim,int w,U&kernel){U D=0;for(int h=0;h<Q;h++){int vals[8];for(int i=0;i<8;i++){int x=(h-J[i]+Q)%Q;vals[i]=z.f[x]^((z.z&bit(x))?m.a[h]:0);}for(int i=0;i<8;i++)if(!(i>>firstdim&1)){int x=vals[i]^vals[i^(1<<firstdim)]^(w?m.a[h]:0);if(!x){++ozero;return false;}D|=bit(x);}if(pc(D)>112){++olarge;return false;}}
 for(U u:kernels[0])if(!(u&D)){kernel=u;return true;}++nokernel;return false;}
int main(int argc,char**argv){initfield();auto cs=cubes();int lo=atoi(argv[1]),hi=atoi(argv[2]);for(int id=lo;id<hi;id++){auto ds=cs[id];vector<int> J;for(int k=0;k<8;k++){int s=0;for(int i=0;i<3;i++)if(k>>i&1)s+=ds[i];J.push_back(s%Q);}for(int g:reps){Model m(ds,J,g);vector<ZF> f;for(int i=0;i<7;i++)f.push_back(calc(m,0,1<<i));for(int r=1;r<=3;r++){ZF z=calc(m,r,0);for(int d=0;d<128;d++){if(d){int p=__builtin_ctz(d);z.z^=f[p].z;for(int h=0;h<Q;h++)z.f[h]^=f[p].f[h];}for(int firstdim=0;firstdim<3;firstdim++)for(int w=0;w<2;w++){U kernel;++otested;if(checkfirst(m,J,z,firstdim,w,kernel)){++passed;cout<<"SURVIVOR "<<id<<" g "<<g<<" r "<<r<<" d "<<(d^(d>>1))<<" first "<<firstdim<<" w "<<w<<" U";for(int x:points(kernel))cout<<" "<<x;cout<<"\n";}}}}}
if(id%10==0)cout<<"PROGRESS "<<id<<" tested="<<otested<<" passed="<<passed<<"\n"<<flush;
}cout<<"END tested="<<otested<<" passed="<<passed<<" zero="<<ozero<<" large="<<olarge<<" nokernel="<<nokernel<<"\n";
}
